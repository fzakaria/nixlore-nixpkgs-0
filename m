From: "lucasfcnunes" <lucasfcnunes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hyperv-guest: add GPU-PV (dxgkrnl) support
Date: Sat, 18 Jul 2026 03:08:17 +0000
Message-ID: <502687.r4727493300@nixpkgs.nixlore.dev>
In-Reply-To: <502687@nixpkgs.nixlore.dev>
References: <502687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502687#pullrequestreview-4727493300
X-GitHub-Login: lucasfcnunes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Setup facter to check gpu vendor and drivers to autosetup this.

PS: 
- I don't know if something like `facterLib.collectVendor` exists...
- Need to import `dxg.nix` in `nixos/modules/hardware/facter/graphics/default.nix`
- Example from https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/facter/graphics/amd.nix

Maybe add something like this:
```nix
# nixos/modules/hardware/facter/graphics/dxg.nix
{ lib, config, ... }:
let
  facterLib = import ../lib.nix lib;
  cfg = config.hardware.facter.detected.graphics.dxg;
in
{
  options.hardware.facter.detected.graphics = {
    dxg.enable = lib.mkEnableOption "Enable the DXG Graphics module" // {
      default = (builtins.elem "dxgkrnl" (
        facterLib.collectDrivers (config.hardware.facter.report.hardware.graphics_card or [ ]) 
      )) || (builtins.elem "1414" (
        facterLib.collectVendorHex (config.hardware.facter.report.hardware.graphics_card or [ ]) 
      ));
      defaultText = "hardware dependent";
    };
  };
  config = lib.mkIf (config.hardware.facter.enable && cfg.enable) {
    virtualisation.hypervGuest.dxgkrnl.enable = true;
  };
}
```

---

Are there any instructions for AMD GPU-PV with Hyper-V?
