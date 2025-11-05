From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/facter: add graphics hardware detection
Date: Wed, 05 Nov 2025 23:39:06 +0000
Message-ID: <458177.rc2496530599@nixpkgs.nixlore.dev>
In-Reply-To: <458177.rc2496235035@nixpkgs.nixlore.dev>
References: <458177@nixpkgs.nixlore.dev> <458177.rc2496235035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458177#discussion_r2496530599
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/system.nix b/nixos/modules/hardware/facter/system.nix
> @@ -6,10 +6,12 @@
> [...]
> -      (config.hardware.facter.report.system or null != null && !options.nixpkgs.hostPlatform.readOnly)
> -      {
> -        hostPlatform = lib.mkDefault config.hardware.facter.report.system;
> -      };
> +  config = lib.mkIf (config.hardware.facter.reportPath != null) {
> +    nixpkgs =
> +      lib.optionalAttrs
> +        (config.hardware.facter.report.system or null != null && !options.nixpkgs.hostPlatform.readOnly)

This is still not fixed. I don' have a `readOnly` attribute available in `hostPlatform`, from what I can see. What's supposed to setup that attribute?
