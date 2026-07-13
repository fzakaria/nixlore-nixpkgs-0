From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] llama-swap: 224 -> 240; nixos/llama-swap: share model cache with llama-cpp
Date: Mon, 13 Jul 2026 19:03:35 +0000
Message-ID: <541027.rc3573389595@nixpkgs.nixlore.dev>
In-Reply-To: <541027.rc3570334262@nixpkgs.nixlore.dev>
References: <541027@nixpkgs.nixlore.dev> <541027.rc3570334262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541027#discussion_r3573389595
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/llama-swap.nix b/nixos/modules/services/networking/llama-swap.nix
> @@ -130,6 +130,9 @@ in
>          Restart = "on-failure";
>          RestartSec = 3;
>  
> +        CacheDirectory = "llama-cpp";
> +        Environment = [ "LLAMA_CACHE=/var/cache/llama-cpp" ];

implemented `useLlamaCppCacheDir`, `llama-swap` used as cache dir by default.
