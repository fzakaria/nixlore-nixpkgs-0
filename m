From: "helgeu" <helgeu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode: evaluation fails on darwin with glibc platform assertion
Date: Mon, 13 Apr 2026 12:08:11 +0000
Message-ID: <509546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509546
X-GitHub-Login: helgeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Since commit 1cbb45d453 ("buildVcode: disable update checks and add missing tools"), evaluating the `vscode` package on darwin fails with:

```
error: Refusing to evaluate package 'glibc-nolibgcc-2.42-51' because it is not available on the requested hostPlatform:
  hostPlatform.system = "aarch64-darwin"
```

## Cause

`glibc.bin`, `gawk`, `gnused`, and `which` were added to the `preFixup` PATH in `pkgs/applications/editors/vscode/generic.nix` without an `isLinux` guard. On darwin, `dontFixup = true` prevents runtime execution, but Nix still evaluates the attribute at derivation construction time.

## Impact

Affects any darwin user with `vscode` in their closure — notably via `programs.vscode.enable = true` in home-manager, where the darwin fonts module evaluates all packages.

## Workaround

Override `preFixup` to `""` on darwin:
```nix
vscode = pkgs.vscode.overrideAttrs (old: {
  preFixup =
    if pkgs.stdenv.hostPlatform.isDarwin
    then ""
    else (old.preFixup or "");
});
```

## Fix

PR: #509545

## References

- Breaking commit: 1cbb45d4539c790da33f593c4dade6577ab22e7c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/509546
