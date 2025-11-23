From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ollama: add vulkan acceleration option
Date: Sun, 23 Nov 2025 09:26:45 +0000
Message-ID: <463430.rc2553920583@nixpkgs.nixlore.dev>
In-Reply-To: <463430.rc2548088865@nixpkgs.nixlore.dev>
References: <463430@nixpkgs.nixlore.dev> <463430.rc2548088865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463430#discussion_r2553920583
X-GitHub-Login: PaulGrandperrin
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

My main motivation is that it would make the user experience easier, not because vulkan would be enabled by default, but because it would work exactly like upstream:
- vulkan is built by default in the main release binary
- vulkan is disabled by default but can be enabled with OLLAMA_VULKAN=1

I can easily imagine a Nix(OS) user installing `nixpkgs#ollama` and running it with `OLLAMA_VULKAN=1` (following the official doc), and not understanding why vulkan doesn't work.

This user would then be likely to bother upstream's dev because he didn't realise there existed a `ollama-vulkan` package in nixpkgs.

I think upstream considers that building vulkan is not experimental anymore, only activating it is now.
