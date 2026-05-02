From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] comfyui: init at 0.29.0; nixos/comfyui: init
Date: Sat, 02 May 2026 04:52:55 +0000
Message-ID: <515744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds ComfyUI 0.20.1 (a modular diffusion model GUI/API/backend with a graph and nodes interface) and ComfyUI-Manager 4.2.1, plus the Comfy-specific Python helpers required by both.

`comfyui` builds without ComfyUI-Manager by default, so the base package stays suitable for Nix-managed custom nodes and does not include Manager's arbitrary project fetching surface. Users who want Manager can opt in with:
```nix
comfyui.override { withManager = true; }
```
The Manager-enabled variant is also covered by `comfyui.tests.withManager`.

Related: #441841 is an earlier draft ComfyUI init by @06kellyjac with useful work around writable runtime paths, custom-node packaging, ComfyUI-GGUF, ComfyUI-Manager caveats, and CUDA/ROCm ergonomics. This PR is a narrower current-version package init; it intentionally leaves the NixOS module and custom-node ecosystem as follow-up/coordination work rather than duplicating that larger scope.

`comfy-kitchen` is built in its source-supported no-CUDA variant; GPU support for ComfyUI comes from the selected `torch` package set.

## Upstream patch

ComfyUI-Manager's prestartup hook unconditionally calls `pip`/`uv` to "self-heal" the Python env (PIPFixer auto-rollback, the unified dependency resolver, per-node `pip install -r requirements.txt`). On Nix that is a read-only store, so `--enable-manager` startup still emits a noisy `error: The interpreter [...] is externally managed` chain before Manager continues loading.

I sent an opt-out switch upstream so distros can disable the auto-install paths without forking: https://github.com/Comfy-Org/ComfyUI-Manager/pull/2851. Once that lands and ships in a release, this package can set `dependency_management = off` (or export `COMFYUI_MANAGER_DEPENDENCY_MANAGEMENT=off`) to make `--enable-manager` clean by default. Until then, users opting in to the manager will see the install errors but Manager itself still loads.

## Local validation

- `nix fmt pkgs/by-name/co/comfyui/package.nix`
- `nix build -L --impure --expr 'let pkgs = import ./. {}; in pkgs.comfyui'`
- `nix build -L --impure --expr 'let pkgs = import ./. {}; in pkgs.comfyui.override { withManager = true; }'`
- `nix build -L --impure --expr 'let pkgs = import ./. {}; in pkgs.comfyui.tests.withManager'`
- `nix path-info -r /nix/store/yp9dhkvf84kmzjsym08qpqzssrnqpvd2-comfyui-0.20.1 | rg 'comfyui-manager' || true` produced no output for the default build closure.
- `nix eval --impure --expr 'let pkgs = import ./. {}; in pkgs.comfyui.passthru.tests.withManager.pname + "-" + pkgs.comfyui.passthru.tests.withManager.version'`
- `nix eval --impure --expr 'let pkgs = import ./. { config.allowUnfree = true; }; in pkgs.comfyui.updateScript'`
- `nix-shell maintainers/scripts/update.nix --argstr package comfyui --argstr skip-prompt true`

`nixpkgs-review-gha` is running for the current PR head: https://github.com/caniko/nixpkgs-review-gha/actions/runs/25518071431

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/515744
base-commit: 71790f46e881b4df67c1c5888238bcca6a742ae4
