From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Thu, 10 Dec 2026 03:11:46 +0000
Message-ID: <550095.c7573650504@nixpkgs.nixlore.dev>
In-Reply-To: <550095@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#issuecomment-7573650504
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should really use tmpfiles.d for that

@SuperSandro2000
I looked into the `tmpfiles.d` suggestion. I agree that the bare `mkdir -p` in `preStart` is not ideal, but I don't think moving just that one directory to `tmpfiles.d` is the right fix here:

- `tmpfiles.d` runs before `preStart`. The existing first-start logic copies `share/comfyui/custom_nodes` only when the directory does not exist. If tmpfiles pre-creates it, that copy is skipped, so we would need an additional "directory is empty" check just to preserve current behavior.
- For the default `dataDir`, the parent is already managed by `StateDirectory`. Adding a tmpfiles rule for both the parent and `custom_nodes` gives two sources of truth for ownership and mode. A later `StateDirectoryMode` change can silently diverge from the hardcoded `0755`.
- Most importantly, it only moves directory creation. It does not address the actual problem: declarative store symlinks are still mixed into the mutable data directory and have to be cleaned up and relinked on every start.

I would rather change the storage model in a follow-up PR based on current master:

- build a read-only store tree containing `models/<installPath>/<name>` and `custom_nodes/<installName>` symlinks;
- generate an `extra_model_paths.yaml` and pass `--extra-model-paths-config` when declarative entries exist;
- keep `dataDir/models` and `dataDir/custom_nodes` for manual content;
- keep the existing store-symlink cleanup for migration, but stop creating new symlinks in `dataDir`;
- document the precedence in the option descriptions.

The YAML would look roughly like this:
```yaml
nix-models:
  base_path: /nix/store/...-comfyui-declarative
  is_default: true
  checkpoints: |
    models/checkpoints
    models/checkpoints-extra
  loras: models/loras

nix-custom-nodes:
  base_path: /nix/store/...-comfyui-declarative
  custom_nodes: |
    custom_nodes
    custom_nodes-extra
```
The two sections are intentional:

- models use `is_default: true`, so the declared paths are inserted before `dataDir/models` and `get_full_path` finds them first;
- custom nodes do not set `is_default`, so the extra path is appended and loaded after the manual path, overwriting duplicate node IDs.

This gives declarative-first behavior for both models and custom nodes. The `custom_nodes` value is the parent directory containing node directories, not the node package directory itself.

The file can be generated declaratively in Nix without hand-writing YAML indentation:
```nix
extraModelPaths = pkgs.writeText "extra_model_paths.yaml" (builtins.toJSON {
  "nix-models" = {
    base_path = "${declarativeTree}";
    is_default = true;
    checkpoints = lib.concatStringsSep "\n" [
      "models/checkpoints"
      "models/checkpoints-extra"
    ];
    loras = "models/loras";
  };

  "nix-custom-nodes" = {
    base_path = "${declarativeTree}";
    custom_nodes = lib.concatStringsSep "\n" [
      "custom_nodes"
      "custom_nodes-extra"
    ];
  };
});
```
`builtins.toJSON` output is valid YAML for ComfyUI's `yaml.safe_load`; the `\n` escapes become real newlines, and `load_extra_path_config` splits them into multiple paths.

Then the module only adds:
```nix
extraArgs = lib.mkBefore (
  lib.optional (cfg.models != [ ] || cfg.customNodes != [ ])
    "--extra-model-paths-config=${extraModelPaths}"
);
```
This also removes the need for `mkdir`/tmpfiles entirely: the manual directories are still created by the existing copy logic or by ComfyUI, while declarative content lives outside `dataDir`.

Would you prefer that I open a separate PR based on current master for this refactor, or adjust the current PR? My preference is a separate PR, because it changes the storage model and would make this PR harder to review.
