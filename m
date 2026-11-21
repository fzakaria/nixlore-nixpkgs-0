From: "favonia" <favonia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cloudflare-ddns: package new options and update assertions
Date: Sat, 21 Nov 2026 12:33:23 +0000
Message-ID: <505505.rc4652484362@nixpkgs.nixlore.dev>
In-Reply-To: <505505.rc4632617996@nixpkgs.nixlore.dev>
References: <505505@nixpkgs.nixlore.dev> <505505.rc4632617996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505505#discussion_r4652484362
X-GitHub-Login: favonia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflare-ddns.nix b/nixos/modules/services/networking/cloudflare-ddns.nix
> @@ -105,6 +158,17 @@ in
>        example = "@hourly";
>      };
>  
> +    tz = lib.mkOption {
> +      type = lib.types.str;
> +      default = "UTC";

Updated in 2d0153119 to use `lib.defaultTo "UTC" config.time.timeZone`. This follows the system time zone by default, with a UTC fallback because `time.timeZone` can be `null` while `tz` requires a string.

I checked the UTC fallback, system time zone inheritance, and a service-specific time zone through NixOS evaluation. In all three cases, the `tz` value and the `TZ` entry in the systemd `Environment` configuration matched the expected time zone.
