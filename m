From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/facter: add core library and system detection
Date: Tue, 21 Oct 2025 15:29:45 +0000
Message-ID: <454237.rc2448774982@nixpkgs.nixlore.dev>
In-Reply-To: <454237.patch.ab49e37a022d@nixpkgs.nixlore.dev>
References: <454237@nixpkgs.nixlore.dev> <454237.patch.ab49e37a022d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454237#discussion_r2448774982
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/system.nix b/nixos/modules/hardware/facter/system.nix
> @@ -0,0 +1,13 @@
> [...]
> +  config,
> +  options,
> +  lib,
> +  ...
> +}:
> +{
> +  nixpkgs = lib.mkIf (!options.nixpkgs.pkgs.isDefined) {
> +    hostPlatform = lib.mkIf (config.hardware.facter.report.system or null != null) (

have to figure out why this is now broken. This used to work in facter.
