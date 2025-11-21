From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ollama: add vulkan acceleration option
Date: Fri, 21 Nov 2025 09:56:27 +0000
Message-ID: <463430.rc2549186049@nixpkgs.nixlore.dev>
In-Reply-To: <463430.rc2548088865@nixpkgs.nixlore.dev>
References: <463430@nixpkgs.nixlore.dev> <463430.rc2548088865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463430#discussion_r2549186049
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

I'll do that, but also, shouldn't vulkan be built by default on linux?

Unlike `rocm` and `cuda`, `vulkan` is not tied to some specific brand, is open source and probably already installed on any user's machine.

Moreover, it's built by default in upstream's binaries.
