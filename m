From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] llama-swap: 224 -> 240; nixos/llama-swap: share model cache with llama-cpp
Date: Mon, 13 Jul 2026 11:49:02 +0000
Message-ID: <541027.rc3570370235@nixpkgs.nixlore.dev>
In-Reply-To: <541027.rc3570334262@nixpkgs.nixlore.dev>
References: <541027@nixpkgs.nixlore.dev> <541027.rc3570334262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541027#discussion_r3570370235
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

To be honest I don't even know which dir was used for cache before this, when running under a normal user new llama.cpp versions use `~/.cache/.huggingface/hub` by default but I don't know how it works under DynamicUser = true and cwd = /tmp. As far as I remember it was just failing to even write to cache.
