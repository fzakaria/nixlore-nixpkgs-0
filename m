From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/facter: add graphics hardware detection
Date: Thu, 06 Nov 2025 08:20:38 +0000
Message-ID: <458177.rc2497964459@nixpkgs.nixlore.dev>
In-Reply-To: <458177.rc2496235035@nixpkgs.nixlore.dev>
References: <458177@nixpkgs.nixlore.dev> <458177.rc2496235035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458177#discussion_r2497964459
X-GitHub-Login: Mic92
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

This check was added because of `nixos/modules/misc/nixpkgs/read-only.nix` in https://github.com/NixOS/nixpkgs/pull/456076
