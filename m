From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/facter: better NVIDIA defaults
Date: Thu, 12 Mar 2026 07:07:12 +0000
Message-ID: <498195.rc2922708036@nixpkgs.nixlore.dev>
In-Reply-To: <498195.patch.39923dccb3b4@nixpkgs.nixlore.dev>
References: <498195@nixpkgs.nixlore.dev> <498195.patch.39923dccb3b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498195#discussion_r2922708036
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/graphics/nvidia.nix b/nixos/modules/hardware/facter/graphics/nvidia.nix
> @@ -0,0 +1,24 @@
> +{ lib, config, ... }:
> +let
> +  cfg = config.hardware.facter.detected.graphics.nvidia;
> +in
> +{
> +  options.hardware.facter.detected.graphics = {
> +    nvidia.enable = lib.mkEnableOption "Enable the NVIDIA Graphics module" // {
> +      default = builtins.elem "nvidia" config.hardware.facter.detected.boot.graphics.kernelModules;

Looks like at least when I installed my framework with dgpu, the gpu driver wasn't loaded, but this should work: 

```
   default = builtins.any
     (card: (card.vendor.hex or "") == "10de")
     (config.hardware.facter.report.hardware.graphics_card or []);
```

Here is my report:
https://github.com/Mic92/dotfiles/blob/main/machines/jacquardmachine/facter.json
