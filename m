From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-swap: add declarative backends.llama-cpp option
Date: Mon, 10 Aug 2026 17:53:03 +0000
Message-ID: <549947.rc3752011541@nixpkgs.nixlore.dev>
In-Reply-To: <549947.patch.311f6368b005@nixpkgs.nixlore.dev>
References: <549947@nixpkgs.nixlore.dev> <549947.patch.311f6368b005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549947#discussion_r3752011541
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/llama-swap.nix b/nixos/modules/services/networking/llama-swap.nix
> @@ -7,7 +7,110 @@
> [...]
> +        (toString modelCfg.model)
> +        "-c"
> +        (toString modelCfg.ctxSize)
> +        "-ngl"
> +        (toString modelCfg.gpuLayers)
> +        "--threads"
> +        (toString modelCfg.threads)
> +        "--no-webui"

This should be optional since llama-swap can let you reach the upstream service's UI, or maybe you built with no web ui so no point adding the flag either
