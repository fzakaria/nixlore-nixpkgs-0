From: "trazfr" <trazfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnscrypt-proxy: add setting resolveLocalQueries
Date: Fri, 02 Oct 2026 21:10:48 +0000
Message-ID: <468239.rc4169869999@nixpkgs.nixlore.dev>
In-Reply-To: <468239.rc4142264139@nixpkgs.nixlore.dev>
References: <468239@nixpkgs.nixlore.dev> <468239.rc4142264139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468239#discussion_r4169869999
X-GitHub-Login: trazfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscrypt-proxy.nix b/nixos/modules/services/networking/dnscrypt-proxy.nix
> @@ -79,11 +79,19 @@ in
> [...]
> +      '';
> +    };
>    };
>  
>    config = lib.mkIf cfg.enable {
>  
> -    networking.nameservers = lib.mkDefault [ "127.0.0.1" ];
> +    networking.nameservers = lib.optional cfg.resolveLocalQueries "127.0.0.1";

:wave: Hello, thanks for the review!

Indeed, adding "127.0.0.1" when `networking.nameservers` is defined elsewhere is not desirable.

This looks like an excellent suggestion!
