From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-swap: add declarative backends.llama-cpp option
Date: Wed, 12 Aug 2026 08:07:38 +0000
Message-ID: <549947.rc3764648450@nixpkgs.nixlore.dev>
In-Reply-To: <549947.rc3752011541@nixpkgs.nixlore.dev>
References: <549947@nixpkgs.nixlore.dev> <549947.rc3752011541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549947#discussion_r3764648450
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

yeah, you can run the whole of comfyui behind llama-swap now

https://github.com/mostlygeek/llama-swap/releases/tag/v249

Pretty handy because even if I unload my comfy models it still eats like 2-8GB until I `systemctl restart` the service. With it behing llama-swap it'll kill it and spin it back up as needed
