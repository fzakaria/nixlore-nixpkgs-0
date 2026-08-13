From: "Squawkykaka" <Squawkykaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncro: init at 2.4.0; init module
Date: Thu, 13 Aug 2026 08:22:16 +0000
Message-ID: <533027.rc3773639739@nixpkgs.nixlore.dev>
In-Reply-To: <533027.patch.b459c017d60f@nixpkgs.nixlore.dev>
References: <533027@nixpkgs.nixlore.dev> <533027.patch.b459c017d60f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533027#discussion_r3773639739
X-GitHub-Login: Squawkykaka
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

`lib.pipe` is bad practice, lib.concatMap also means the call to filter can be skipped

```suggestion
  upstreamPublicKeys = lib.unique (
    lib.concatMap (
      upstream:
      let
        key = if builtins.isAttrs upstream then upstream.public_key or "" else upstream;
      in
      if key == "" then [ ] else [ key ]
    ) ((cfg.settings.upstreams or [ ]) ++ fallbackPublicKeys)
  );
```
