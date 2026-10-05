From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncro: init at 2.4.0; init module
Date: Mon, 05 Oct 2026 17:24:46 +0000
Message-ID: <533027.rc4186814194@nixpkgs.nixlore.dev>
In-Reply-To: <533027.rc4110294087@nixpkgs.nixlore.dev>
References: <533027@nixpkgs.nixlore.dev> <533027.rc4110294087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533027#discussion_r4186814194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ncro.nix b/nixos/modules/services/networking/ncro.nix
> @@ -0,0 +1,166 @@
> [...]
> +    let
> +      raw = if addr == "" then ":8080" else addr;
> +    in
> +    if lib.hasPrefix ":" raw then "0.0.0.0${raw}" else raw;
> +
> +  fallbackPublicKeys = lib.optional (cfg.settings.fallback_cache.enabled or false) (
> +    cfg.settings.fallback_cache.public_key
> +      or "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="

Indeed, but I do not want to expand the scope of this module tbh as that will delay things by a lot and start discussions.
