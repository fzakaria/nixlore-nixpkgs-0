From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ollama: add vulkan acceleration option
Date: Thu, 20 Nov 2025 23:58:52 +0000
Message-ID: <463430.rc2548088865@nixpkgs.nixlore.dev>
In-Reply-To: <463430.patch.7014a7115579@nixpkgs.nixlore.dev>
References: <463430@nixpkgs.nixlore.dev> <463430.patch.7014a7115579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463430#discussion_r2548088865
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -196,6 +198,9 @@ in
>          }
>          // lib.optionalAttrs (cfg.rocmOverrideGfx != null) {
>            HSA_OVERRIDE_GFX_VERSION = cfg.rocmOverrideGfx;
> +        }
> +        // lib.optionalAttrs (cfg.acceleration == "vulkan") {
> +          OLLAMA_VULKAN = "1";

I wonder if it might be better to add this to the `ollama-vulkan` wrapper instead, around [these lines](https://github.com/NixOS/nixpkgs/blob/baa40a5be0cd536fc753a74fe763a75476abb2a7/pkgs/by-name/ol/ollama/package.nix#L120-L122)? That way it should work the same for the service, but should additionally affect anyone running `ollama serve` without the service.
