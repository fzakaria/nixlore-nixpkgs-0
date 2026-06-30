From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald: migrate to RFC 42-style settings
Date: Tue, 30 Jun 2026 03:33:56 +0000
Message-ID: <536538.rc3495982307@nixpkgs.nixlore.dev>
In-Reply-To: <536538.rc3494508757@nixpkgs.nixlore.dev>
References: <536538@nixpkgs.nixlore.dev> <536538.rc3494508757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536538#discussion_r3495982307
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
> @@ -10,111 +9,84 @@ let
> [...]
>    };
>  
>    config = {
> +    # NixOS defaults that differ from upstream. Storage's is on the option above.
> +    services.journald.settings.Journal = {
> +      RateLimitIntervalSec = lib.mkDefault "30s";
> +      RateLimitBurst = lib.mkDefault 10000;
> +    };

Good call.
