From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/facter: add networking configuration
Date: Fri, 24 Oct 2025 09:45:41 +0000
Message-ID: <455151.rc2459572146@nixpkgs.nixlore.dev>
In-Reply-To: <455151.patch.674175180128@nixpkgs.nixlore.dev>
References: <455151@nixpkgs.nixlore.dev> <455151.patch.674175180128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455151#discussion_r2459572146
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/networking/intel.nix b/nixos/modules/hardware/facter/networking/intel.nix
> @@ -0,0 +1,57 @@
> +{ lib, config, ... }:
> +let
> +  inherit (config.hardware.facter) report;
> +  cfg = config.hardware.facter.detected.networking.intel;
> +in
> +{
> +  options.hardware.facter.detected.networking.intel = with lib; {
> +    _2200BG.enable = mkEnableOption "Enable the Facter Intel 2200BG module" // {

This will get an "Whether to enable"  prefix which reads wrong.
