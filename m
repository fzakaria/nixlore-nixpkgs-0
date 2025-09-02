From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] irqbalance: 1.9.4 -> 1.9.4-unstable-2025-06-10
Date: Tue, 02 Sep 2025 03:48:22 +0000
Message-ID: <439411.c3243689302@nixpkgs.nixlore.dev>
In-Reply-To: <439411@nixpkgs.nixlore.dev>
References: <439411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439411#issuecomment-3243689302
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with:
```
{ config, lib, pkgs, inputs, ... }:

{
  disabledModules = [ "services/hardware/irqbalance.nix" ];
  imports = [
    "${inputs.irqbalance}/nixos/modules/services/hardware/irqbalance.nix"
  ];
  nixpkgs.overlays = [
    (final: prev: {
      irqbalance = import inputs.irqbalance {
        system = pkgs.system;
      };
    })
  ];
  services.irqbalance.enable = true;
  services.irqbalance.package = pkgs.irqbalance.irqbalance;
}
```
