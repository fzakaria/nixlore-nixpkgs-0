From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: add ROCm support
Date: Mon, 27 Oct 2025 13:20:49 +0000
Message-ID: <454399.rc2465650728@nixpkgs.nixlore.dev>
In-Reply-To: <454399.rc2463168444@nixpkgs.nixlore.dev>
References: <454399@nixpkgs.nixlore.dev> <454399.rc2463168444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454399#discussion_r2465650728
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
> @@ -283,6 +283,11 @@ let
>      else
>        "cairo-gtk3${lib.optionalString waylandSupport "-wayland"}";
>  
> +  onnxruntime' = onnxruntime.override {
> +    # Disable ROCm GPU support for onnxruntime in firefox due to security concerns

Firefox uses a dedicated [inference content process](https://firefox-source-docs.mozilla.org/dom/ipc/process_model.html#inference-content), so that it can crash all by itself (e.g. due to oom), if need be.

The current inference process only uses CPU/SIMD features. This will change with the upcoming [speech recognition](https://bugzilla.mozilla.org/show_bug.cgi?id=1940906) feature. There will likely be a (separate?) [`HWInference` process](https://phabricator.services.mozilla.com/D268417) with access to the GPU and other accelerators.

> This process will also be used for tasks unrelated to speech recognition:
ONNX Runtime (for non-LLM type inference) and `llama.cpp` (for LLM-type
inference) will be taught to run inside the `HWInference` process, to be able to
use hardware acceleration.

I think shipping onnxruntime with accelerator support is therefore only a question of when, not if, so we might as well ship it now.
