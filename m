From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fzf-git-sh: support custom runtime providers for bat and fzf
Date: Mon, 18 May 2026 12:12:10 +0000
Message-ID: <521555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521555
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the feature request

`pkgs.fzf-git-sh` patches upstream command references to absolute Nix store paths, including `fzf` and `bat`. That makes sense for the default so the package stays self-contained and reproducible, but would be nice to have option for custom `bat`/`fzf` providers. for  users who already manage those tools with something else (e.g., `mise`, Homebrew, local wrappers, etc.) and want to avoid duplicate Nix-built tool closures.

## Current behavior

Package path:

```nix
pkgs/by-name/fz/fzf-git-sh/package.nix
```

Relevant package behavior:

```nix
postPatch = ''
  sed -i \
    -e "s,\bfzf\b,${fzf}/bin/fzf," \
    -e "s,\bbat\b,${bat}/bin/bat," \
    ...
    fzf-git.sh
'';
```

This forces nixpkgs `bat` and `fzf` providers even when the user has other runtime providers.

## Expected behavior

Default behavior remains unchanged:

```nix
pkgs.fzf-git-sh
```

Custom derivation-shaped providers are supported and documented:

```nix
pkgs.fzf-git-sh.override {
  bat = customBatProvider;
  fzf = customFzfProvider;
}
```

Example local wrapper:

```nix
let
  runtimeTool = name: path:
    pkgs.writeShellScriptBin name ''
      exec ${path} "$@"
    '';
in
pkgs.fzf-git-sh.override {
  bat = runtimeTool "bat" "/Users/example/.local/share/mise/shims/bat";
  fzf = runtimeTool "fzf" "/Users/example/.local/share/mise/shims/fzf";
}
```

This keeps the nixpkgs interface pure while allowing local configs to choose host-backed wrappers.

## Possible implementation

Smallest option: document `override { bat = ...; fzf = ...; }` as supported.

Other possible options:

1. Add `passthru.withRuntimeTools { bat = ...; fzf = ...; }`.
2. Add `fzf-git-sh-unwrapped` for upstream PATH-based behavior.

The current function inputs already make the override technically possible.

## Why this fits upstream behavior

Upstream `fzf-git.sh` is runtime-environment oriented:

- `fzf` is expected to be available to the user's shell environment.
- `bat` is optional.
- `FZF_GIT_CAT` can override the file preview command.
- `_fzf_git_fzf` can be redefined to customize fzf invocation.

So nixpkgs can keep its self-contained default while making alternate providers more ergonomic.

Notify maintainers: @deejayem

---
GitHub: https://github.com/NixOS/nixpkgs/issues/521555
