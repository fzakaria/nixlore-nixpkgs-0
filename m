From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ollama: add vulkan acceleration option
Date: Sun, 23 Nov 2025 08:24:35 +0000
Message-ID: <463430.rc2553874021@nixpkgs.nixlore.dev>
In-Reply-To: <463430.rc2548088865@nixpkgs.nixlore.dev>
References: <463430@nixpkgs.nixlore.dev> <463430.rc2548088865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463430#discussion_r2553874021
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

> I'll do that, but also, shouldn't vulkan be built by default on linux?

Do you mean making the `ollama` package equivalent to the `ollama-vulkan` package? That might not be a bad idea at some point in the future, once the vulkan build leaves its experimental phase, though even then I'm not entirely convinced that it's a good idea. [As I mentioned](https://github.com/NixOS/nixpkgs/pull/463430#pullrequestreview-3490511950), in my (admittedly unusual) situation, my CPU is faster than my GPU. If vulkan does end up being enabled by default in the future, it should still be easy to disable, maybe by creating an `ollama-cpu` package with `acceleration = false;`.

> Moreover, it's built by default in upstream's binaries.

Does this mean that it'll try using the GPU via vulkan by default, and that `OLLAMA_VULKAN=0` is necessary to disable it? Or that the vulkan runner is built by default, but it needs to be enabled with `OLLAMA_VULKAN=1`?
