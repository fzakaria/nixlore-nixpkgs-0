From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: electron-unwrapped-39.8.2 fails to build (39-angle-patchdir.patch hunk FAILED) blocking bitwarden-desktop on nixpkgs-unstable
Date: Sat, 21 Mar 2026 13:10:08 +0000
Message-ID: <501941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501941
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

`nixos-rebuild switch` fails because `electron-unwrapped-39.8.2` cannot apply `39-angle-patchdir.patch`, which blocks `bitwarden-desktop` build.

## Steps To Reproduce

1. Use `nixpkgs-unstable` pinned to `f8573b9c935cfaa162dd62cc9e75ae2db86f85df`
2. Add `bitwarden-desktop` to `environment.systemPackages`
3. Run:

```bash
sudo nixos-rebuild switch --flake .#nixos
```

## Expected behavior

System rebuild completes successfully and `bitwarden-desktop` is installed.

## Actual behavior

Build fails at:

```
error: Cannot build '/nix/store/...-electron-unwrapped-39.8.2.drv'.
...
applying patch ...-39-angle-patchdir.patch
patching file electron/patches/config.json
Hunk #1 FAILED at 14.
1 out of 1 hunk FAILED -- saving rejects to file electron/patches/config.json.rej
```

Then `bitwarden-desktop` and system derivation fail due to dependency failure.

## Additional context

- `nixos-version`: `26.05.20260316.f8573b9 (Yarara)`
- `nix --version`: `nix (Nix) 2.31.3`
- `kernel`: `Linux 6.18.18 x86_64`
- Flake uses `nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable"` with lock rev `f8573b9c935cfaa162dd62cc9e75ae2db86f85df`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/501941
