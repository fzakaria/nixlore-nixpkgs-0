From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] llama-swap: 224 -> 240; nixos/llama-swap: share model cache with llama-cpp
Date: Thu, 16 Jul 2026 13:04:26 +0000
Message-ID: <541027.rc3595639165@nixpkgs.nixlore.dev>
In-Reply-To: <541027.rc3595495535@nixpkgs.nixlore.dev>
References: <541027@nixpkgs.nixlore.dev> <541027.rc3595495535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541027#discussion_r3595639165
X-GitHub-Login: jaredmontoya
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

I think 
```nix
systemd.services.llama-swap.serviceConfig.CacheDirectory = if cfg.useLlamaCppCacheDir then config.systemd.services.llama-swap.serviceConfig.CacheDirectory else "llama-swap";
```
Will cause infinite recursion error when `useLlamaCppCacheDir` is true. Because you can't set something with the value of itself that wasn't set yet.
