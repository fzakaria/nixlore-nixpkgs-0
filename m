From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncro: init at 2.4.0; init module
Date: Thu, 13 Aug 2026 09:28:58 +0000
Message-ID: <533027.rc3774097867@nixpkgs.nixlore.dev>
In-Reply-To: <533027.rc3773639739@nixpkgs.nixlore.dev>
References: <533027@nixpkgs.nixlore.dev> <533027.rc3773639739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533027#discussion_r3774097867
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ncro.nix b/nixos/modules/services/networking/ncro.nix
> @@ -0,0 +1,166 @@
> [...]
> +    if lib.hasPrefix ":" raw then "0.0.0.0${raw}" else raw;
> +
> +  fallbackPublicKeys = lib.optional (cfg.settings.fallback_cache.enabled or false) (
> +    cfg.settings.fallback_cache.public_key
> +      or "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
> +  );
> +
> +  upstreamPublicKeys = lib.pipe ((cfg.settings.upstreams or [ ]) ++ fallbackPublicKeys) [

> lib.pipe is bad practice

According to who?
