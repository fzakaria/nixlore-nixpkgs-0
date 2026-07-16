From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] llama-swap: 224 -> 240; nixos/llama-swap: share model cache with llama-cpp
Date: Thu, 16 Jul 2026 12:45:35 +0000
Message-ID: <541027.rc3595503892@nixpkgs.nixlore.dev>
In-Reply-To: <541027.patch.2ef1bb2b3e6b@nixpkgs.nixlore.dev>
References: <541027@nixpkgs.nixlore.dev> <541027.patch.2ef1bb2b3e6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541027#discussion_r3595503892
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/llama-swap.nix b/nixos/modules/services/networking/llama-swap.nix
> @@ -42,6 +42,15 @@ in
> [...]
>      };
>  
> +    useLlamaCppCacheDir = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = ''
> +        Whether to use {file}`/var/cache/llama-cpp` as {env}`LLAMA_CACHE` instead
> +        of {file}`/var/cache/llama-swap` to share models with {option}`services.llama-cpp`.

```suggestion
        of {file}`/var/cache/llama-swap` to share models and other cached files with {option}`services.llama-cpp`.
```
