From: "gui-wf" <gui-wf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/lxc-image-metadata: uses deprecated pkgs.system
Date: Wed, 04 Feb 2026 19:44:20 +0000
Message-ID: <487027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487027
X-GitHub-Login: gui-wf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

The `lxc-image-metadata.nix` module uses the deprecated `pkgs.system` attribute, which triggers an evaluation warning:

```
evaluation warning: 'system' has been renamed to/replaced by 'stdenv.hostPlatform.system'
```

## Location

`nixos/modules/virtualisation/lxc-image-metadata.nix` lines 90 and 93:

```nix
architecture = builtins.elemAt (builtins.match "^([a-z0-9_]+).+" (toString pkgs.system)) 0;
```

```nix
description = "${config.system.nixos.distroName} ${config.system.nixos.codeName} ${config.system.nixos.label} ${pkgs.system}";
```

## Steps to Reproduce

1. Have a NixOS configuration with `virtualisation.containers.enable = true`
2. Run `nix flake check`
3. Observe the warning during evaluation

## Expected Behavior

No deprecation warning should be emitted.

## Suggested Fix

Replace `pkgs.system` with `pkgs.stdenv.hostPlatform.system`:

```nix
architecture = builtins.elemAt (builtins.match "^([a-z0-9_]+).+" (toString pkgs.stdenv.hostPlatform.system)) 0;
```

```nix
description = "${config.system.nixos.distroName} ${config.system.nixos.codeName} ${config.system.nixos.label} ${pkgs.stdenv.hostPlatform.system}";
```

## Metadata

- NixOS version: 25.11
- Discovered via `nix flake check`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/487027
