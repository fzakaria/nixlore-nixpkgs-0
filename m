From: "stackcoder" <stackcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swap: trigger device readiness
Date: Sat, 01 Aug 2026 22:14:15 +0000
Message-ID: <530286.rc3696777069@nixpkgs.nixlore.dev>
In-Reply-To: <530286.rc3693256439@nixpkgs.nixlore.dev>
References: <530286@nixpkgs.nixlore.dev> <530286.rc3693256439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530286#discussion_r3696777069
X-GitHub-Login: stackcoder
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

In the moment of [cryptsetup plainOpen](https://github.com/Atemu/nixpkgs/blob/a8f871c1483115f0480ebee2f756141952a065d9/nixos/modules/config/swap.nix#L322) the file "becomes" a new device. This device is called e.g. `/dev/mapper/var-lib-swapfile` and systemd does not recognize it.

The workaround suggested by @smaeul lacks the additional substring check and makes my system reliability boot.
Of course I can create a new issue for this, however it will be pretty much the same like the current one.
