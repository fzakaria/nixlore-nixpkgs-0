From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ollama: add vulkan acceleration option
Date: Sun, 23 Nov 2025 10:16:33 +0000
Message-ID: <463430.rc2553962431@nixpkgs.nixlore.dev>
In-Reply-To: <463430.rc2548088865@nixpkgs.nixlore.dev>
References: <463430@nixpkgs.nixlore.dev> <463430.rc2548088865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463430#discussion_r2553962431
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

I think that makes sense: once it's possible to match upstream, it's probably a good idea to make their default the default `ollama` package.

However, I just tried running `ollama-vulkan` from `nixpkgs-unstable` (this PR hasn't been merged into unstable yet, so the wrapper isn't affecting `OLLAMA_VULKAN`), and the following isn't accurate for me:

> * vulkan is disabled by default but can be enabled with OLLAMA_VULKAN=1

I actually found that `ollama serve` would always use my integrated GPU, both when `OLLAMA_VULKAN` wasn't set to any value, and even when `OLLAMA_VULKAN=0` was set. Perhaps that's due to the build process being different somehow, or maybe just my environment is causing that for some reason. For now, I don't feel like `ollama-vulkan` is ready to be the default.
