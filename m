From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/facter: better NVIDIA defaults
Date: Thu, 12 Mar 2026 07:57:01 +0000
Message-ID: <498195.rc2922900137@nixpkgs.nixlore.dev>
In-Reply-To: <498195.rc2922708036@nixpkgs.nixlore.dev>
References: <498195@nixpkgs.nixlore.dev> <498195.rc2922708036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498195#discussion_r2922900137
X-GitHub-Login: yajo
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

Looks like a bug in nixos-facter. If it's detecting an nvidia card, it should propose you to use the nvidia module, right? At least, that's how it looks in [my report](https://gitlab.com/moduon/islands/-/blob/eb8c3ade0f829de1bcff8dc3089493ab29e7f7be/hosts/iceland/facter.json#L1393-1396).
