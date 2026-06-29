From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald: migrate to RFC 42-style settings
Date: Mon, 29 Jun 2026 20:26:09 +0000
Message-ID: <536538.rc3494508757@nixpkgs.nixlore.dev>
In-Reply-To: <536538.patch.337890d592b1@nixpkgs.nixlore.dev>
References: <536538@nixpkgs.nixlore.dev> <536538.patch.337890d592b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536538#discussion_r3494508757
X-GitHub-Login: isabelroses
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

perhaps these should also be under a the option definitions like you have done with `options.Storage` . just thinking about this from a point of observerablity.
