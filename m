From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: make-options-doc: builtins.toFile creates options.json without proper store path context
Date: Sat, 31 Jan 2026 17:59:12 +0000
Message-ID: <485682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485682
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

`nixos/lib/make-options-doc/default.nix` uses `builtins.toFile` to create `options.json` in a way that loses store path context, triggering a warning:
```
warning: Using 'builtins.toFile' to create a file named 'options.json' that references the store path '/nix/store/...-source' without a proper context. The resulting file will not have a correct store reference, so this is unreliable and may stop working in the future.
```
## Location

https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/make-options-doc/default.nix#L217
```nix
options = builtins.toFile "options.json" (
  builtins.unsafeDiscardStringContext (builtins.toJSON optionsNix)
);
```
## Context

The use of `builtins.toFile` with `builtins.unsafeDiscardStringContext` appears to be a deliberate performance optimization:

- `builtins.toFile` runs at **evaluation time** and creates the file directly in the store without a derivation (faster)
- `pkgs.writeText` creates a **derivation** that runs at build time (slower, but properly tracks dependencies)

Since `builtins.toFile` cannot reference store paths, `unsafeDiscardStringContext` is used to strip the context. This works but loses dependency tracking, which Nix now warns about.

## Impact

- Currently a warning, but the message indicates this may break in future Nix versions
- Affects any NixOS configuration that builds documentation
- Triggered during `nixos-rebuild`, `nix build`, or `nix eval` of NixOS configurations

## Suggested Fix

Replace `builtins.toFile` with `pkgs.writeText` or similar derivation-based approach that properly tracks store path context. This may have a performance impact on documentation builds.

## Reproduction

Build any NixOS configuration:
```bash
nix build .#nixosConfigurations.<hostname>.config.system.build.toplevel
```
## Metadata

- NixOS version: unstable (nixpkgs master)
- Nix version: 2.33.1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/485682
