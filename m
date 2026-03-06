From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/journald: migrate to rfc42-style config
Date: Fri, 06 Mar 2026 04:54:09 +0000
Message-ID: <455499.rc2893814250@nixpkgs.nixlore.dev>
In-Reply-To: <455499.patch.93111d719625@nixpkgs.nixlore.dev>
References: <455499@nixpkgs.nixlore.dev> <455499.patch.93111d719625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455499#discussion_r2893814250
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
> @@ -14,87 +13,71 @@ in
> [...]
> -      type = lib.types.enum [
> -        "persistent"
> -        "volatile"
> -        "auto"
> -        "none"
> -      ];
> +    services.journald.settings.Journal = lib.mkOption {
> +      default = { };

The old module set `Storage = "persistent"` and `RateLimitBurst = 10000` as NixOS-specific defaults that differ from systemd's upstream ("auto" and 1000 respectively). So anyone upgrading stops getting persistent journal storage without touching their config, which means logs quietly vanish on reboot. This needs `Storage = lib.mkDefault "persistent"` and `RateLimitBurst = 10000` somewhere in the config block to preserve existing behavior.
