From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swap: trigger device readiness
Date: Sat, 01 Aug 2026 09:27:28 +0000
Message-ID: <530286.rc3695334108@nixpkgs.nixlore.dev>
In-Reply-To: <530286.rc3693256439@nixpkgs.nixlore.dev>
References: <530286@nixpkgs.nixlore.dev> <530286.rc3693256439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530286#discussion_r3695334108
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
> @@ -106,6 +106,11 @@ let
>            description = "Path of the device or swap file.";
>          };
>  
> +        isDevice = mkOption {
> +          default = lib.substring 0 5 config.device == "/dev/";

These options declare the properties of the backing storage. Enabling random encryption on a swapfile does not turn it into a block storage device.

The actual udev trigger is done on the realDevice further down in the patch – just like in that comment.

I don't think udev is applicable to swap files? I don't know what signal systemd waits for in case of a swap file. Perhaps the udev readiness of the device which that swap file's filesystem is on?

Anyhow, this PR does not concern itself with swap files (as should be obvious from the title), so I'd ask you to take this discussion elsewhere.
