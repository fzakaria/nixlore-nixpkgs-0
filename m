From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hardware.displaylink: fix unknown driver assertion
Date: Thu, 19 Feb 2026 05:37:12 +0000
Message-ID: <491981.rc2825770790@nixpkgs.nixlore.dev>
In-Reply-To: <491981.patch.71f94c224a0f@nixpkgs.nixlore.dev>
References: <491981@nixpkgs.nixlore.dev> <491981.patch.71f94c224a0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491981#discussion_r2825770790
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/displaylink.nix b/nixos/modules/hardware/video/displaylink.nix
> @@ -23,6 +23,16 @@ in
>      boot.extraModulePackages = [ evdi ];
>      boot.kernelModules = [ "evdi" ];
>  
> +    services.xserver.drivers = [
> +      {
> +        name = "displaylink";
> +        # We configure the driver here instead of letting the xserver module do it.
> +        ignore = true;

I'm happy to bikeshed on the name. E.g., "externallyConfigured", or something like that?
