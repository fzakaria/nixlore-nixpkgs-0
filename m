From: "MulpinKR" <MulpinKR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos-cleanup: init at 0.1.0
Date: Fri, 07 Aug 2026 17:10:03 +0000
Message-ID: <550243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550243
X-GitHub-Login: MulpinKR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds **`nixos-cleanup`** — a small CLI utility that frees up space on a NixOS root partition in one command, covering the usual suspects:

- Nix store: old system/user generations, `nix-store --gc`, `nix-store --optimise`, stale derivation logs
- System: journal vacuum, `/tmp`/`/var/tmp` age-based cleanup, unused flatpak (system)
- User: npm/vivaldi/mozilla/nix/cargo/go/pip caches, flatpak cache, trash, unused flatpak (user)

It is **dry-run by default** (`-y` to actually clean), prints how much space each step frees, and ends with a report of the biggest space consumers on `/`.

Implementation details:

- Single Python 3 script, stdlib only, no runtime dependencies
- The derivation re-points the script's `nix-shell` shebang at the packaged `python3` so the installed binary needs nothing from PATH/channels
- `meta.mainProgram` set so `nix run nixpkgs#nixos-cleanup` works
- GPL-3.0, maintainer added

## Things done

- [x] Fits `pkgs/by-name` (directory `ni/nixos-cleanup`, auto-registered)
- [x] `nix build .#nixos-cleanup` succeeds
- [x] `nix build .#nixos-cleanup --no-link --print-out-paths` runs the binary: `nixos-cleanup --version` -> `nixos-cleanup 0.1.0`
- [x] Formatting passes `nixfmt`

## Not tested

- Other platforms (only `x86_64-linux` is confirmed)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/550243
base-commit: f527b7033dc6e6901ecbc6b7e54313a39e258e59
