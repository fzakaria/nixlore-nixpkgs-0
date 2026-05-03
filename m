From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/boot: add boot.loader.efi.firmwareTimeout option
Date: Sun, 03 May 2026 21:02:51 +0000
Message-ID: <504257.rc3178768039@nixpkgs.nixlore.dev>
In-Reply-To: <504257.patch.a63691bc6499@nixpkgs.nixlore.dev>
References: <504257@nixpkgs.nixlore.dev> <504257.patch.a63691bc6499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504257#discussion_r3178768039
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/efi.nix b/nixos/modules/system/boot/loader/efi.nix
> @@ -13,5 +23,127 @@
> [...]
> +      assertions = [
> +        {
> +          assertion = cfg.canTouchEfiVariables;
> +          message = "boot.loader.efi.bootOrder requires boot.loader.efi.canTouchEfiVariables to be true.";
> +        }
> +      ];
> +
> +      system.activationScripts.efi-boot-order = {

Please don't add any new activation scripts. We're trying to remove them. See #475305

This could just as well be a systemd service. There is no need to do this particularly early either.
