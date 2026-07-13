From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] llama-swap: 224 -> 240; nixos/llama-swap: share model cache with llama-cpp
Date: Mon, 13 Jul 2026 15:45:43 +0000
Message-ID: <541027.rc3572043121@nixpkgs.nixlore.dev>
In-Reply-To: <541027.rc3570334262@nixpkgs.nixlore.dev>
References: <541027@nixpkgs.nixlore.dev> <541027.rc3570334262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541027#discussion_r3572043121
X-GitHub-Login: 06kellyjac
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

We should not be sharing a cache directory with `llama-cpp`, certainly by default.

Maybe as `services.llama-swap.shareLlamaCppCache = true;` but it can not be default.

`llama-swap` is for various different AI backends including but not limited to `llama.cpp`, `stable-diffusion.cpp`, `whisper`, `kokoro`, etc.

On my machine I set `LLAMA_CACHE` globally (and I don't use the llama.cpp nixos module at all) so it's picked up by both llama-swap calling llama-server and also any manual CLI use.

We should have a `CacheDirectory = "llama-swap";` though for if people use the llama.cpp vulkan backend or other tools that need some kind of cache.
If users want to point specific programs to look in specific locations (and provide access) they're free to do so :)
