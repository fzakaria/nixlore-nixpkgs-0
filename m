From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow to pass extra initrd archives to the bootloader
Date: Thu, 25 Jun 2026 22:01:51 +0000
Message-ID: <534265.rc3477946635@nixpkgs.nixlore.dev>
In-Reply-To: <534265.rc3467906822@nixpkgs.nixlore.dev>
References: <534265@nixpkgs.nixlore.dev> <534265.rc3467906822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534265#discussion_r3477946635
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/multi-initrd.nix b/nixos/modules/system/boot/multi-initrd.nix
> @@ -0,0 +1,21 @@
> +{ config, lib, ... }:
> +{
> +  options.system.boot.additionalInitrd = {

I personally would prefer `system.boot.extraInitrd[.paths]` (and `extraInitrdPaths` in the bootloader install scripts). "additional" is a bit too long, and multi sounds like another type of initrd combining multiple things (but simply specify more initrds than just one).
