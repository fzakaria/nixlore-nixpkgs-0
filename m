From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/amazon-image: optional erofs Nix store and ESP size
Date: Mon, 23 Nov 2026 08:20:41 +0000
Message-ID: <590219.rc4663314445@nixpkgs.nixlore.dev>
In-Reply-To: <590219.patch.9ea821f205a0@nixpkgs.nixlore.dev>
References: <590219@nixpkgs.nixlore.dev> <590219.patch.9ea821f205a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590219#discussion_r4663314445
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
> @@ -60,6 +63,31 @@ let
> [...]
> +  storeFileSystems =
> +    {
> +      root = { };
> +      erofs."/nix/store" = {
> +        device = storeDevice;
> +        fsType = "erofs";
> +      };
> +      erofs-overlay = {

I'm wondering if we should be storing the nix store database *in* the erofs partition instead of the root file system partition.

Then use https://nix.dev/manual/nix/2.36/store/types/experimental-local-overlay-store to mount it.

It's a bit odd that now the nix database and the nix store are separate
