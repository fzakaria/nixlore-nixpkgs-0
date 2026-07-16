From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] llama-swap: 224 -> 240; nixos/llama-swap: share model cache with llama-cpp
Date: Thu, 16 Jul 2026 14:00:17 +0000
Message-ID: <541027.rc3596093168@nixpkgs.nixlore.dev>
In-Reply-To: <541027.rc3595495535@nixpkgs.nixlore.dev>
References: <541027@nixpkgs.nixlore.dev> <541027.rc3595495535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541027#discussion_r3596093168
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/llama-swap.nix b/nixos/modules/services/networking/llama-swap.nix
> @@ -130,6 +139,11 @@ in
>          Restart = "on-failure";
>          RestartSec = 3;
>  
> +        CacheDirectory = if cfg.useLlamaCppCacheDir then "llama-cpp" else "llama-swap";
> +        Environment = [
> +          "LLAMA_CACHE=/var/cache/${config.systemd.services.llama-swap.serviceConfig.CacheDirectory}"
> +        ];
> +

1. I see, I thought you were referencing `systemd.services.llama-cpp` rather than hard coding "llama-cpp". If someone changes `config.systemd.services.llama-cpp.serviceConfig.CacheDirectory` it'd still be pointing to the wrong place.
2. I don't really want `LLAMA_CACHE` being set at all if `useLlamaCppCacheDir` isn't on. doing what you have now for `XDG_CACHE_HOME` could be fine. If you can confirm that `systemd.services.llama-swap.environment.LLAMA_CACHE = "/something/else";` would still take priority then I'd consider always setting it.

```suggestion
        CacheDirectory = if cfg.useLlamaCppCacheDir then config.systemd.services.llama-cpp.serviceConfig.CacheDirectory else "llama-swap";
        Environment = lib.optionals cfg.useLlamaCppCacheDir [
          "LLAMA_CACHE=/var/cache/${config.systemd.services.llama-cpp.serviceConfig.CacheDirectory}"
        ];

```
