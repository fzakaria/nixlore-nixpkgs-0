From: "SaherSec" <SaherSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/cosmic: `fonts.packages` (fira, open-sans) can't be excluded
Date: Wed, 09 Dec 2026 16:22:05 +0000
Message-ID: <599903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599903
X-GitHub-Login: SaherSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

`nixos/modules/services/desktop-managers/cosmic.nix` adds three fonts to
`fonts.packages` unconditionally:

```nix
fonts.packages = with pkgs; [
  fira
  noto-fonts
  open-sans
];
```

`environment.cosmic.excludePackages` only filters `environment.systemPackages`,
so a system that themes COSMIC with other fonts carries them anyway. Fira
alone is 104 MB:

| Package (nixos-26.11, `8ffbc60`) | Closure size |
|---|---|
| `fira-4.301` | 104 056 896 B |
| `open-sans-1.11` | 2 873 368 B |
| `noto-fonts-2026.11.01` | 51 461 664 B |

The only way out today is `fonts.packages = lib.mkForce [ … ]`, which also
silently drops every font that other modules or the user's own config add.

## Proposal

Run the list through the same filter as the packages, so the existing option
covers it:

```nix
fonts.packages = utils.removePackagesByName (with pkgs; [
  fira
  noto-fonts
  open-sans
]) config.environment.cosmic.excludePackages;
```

Then `environment.cosmic.excludePackages = [ pkgs.fira pkgs.open-sans ];`
works as users expect. The defaults don't change. (A separate
`services.desktopManager.cosmic.fonts.enable` option would also work; reusing
`excludePackages` needs no new option.)

## Versions

- nixpkgs `nixos-26.11` at `8ffbc60b79e394393670d18a3c9a6b3d72aac6eb`
- COSMIC 1.11

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599903
