From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper-cpp: fix builds with vulkanSupport
Date: Sun, 17 Aug 2025 18:33:15 +0000
Message-ID: <434368.rc2280977920@nixpkgs.nixlore.dev>
In-Reply-To: <434368.rc2280702696@nixpkgs.nixlore.dev>
References: <434368@nixpkgs.nixlore.dev> <434368.rc2280702696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434368#discussion_r2280977920
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisper-cpp/package.nix b/pkgs/by-name/wh/whisper-cpp/package.nix
> @@ -86,7 +86,12 @@ effectiveStdenv.mkDerivation (finalAttrs: {
> [...]
>    # the models to the current directory of where it is being run from.
> -  patches = [ ./download-models.patch ];
> +  patches = [
> +    ./download-models.patch
> +  ]
> +  # whisper-cpp's copy of the ggml library needs the same bfloat16 patch
> +  # as llama-cpp's to build correctly with Vulkan enabled.
> +  ++ lib.optionals vulkanSupport [ ../../ll/llama-cpp/disable_bfloat16.patch ];

Looks like there's some upstream work on fixing the issue that makes this patch necessary (https://github.com/ggml-org/llama.cpp/issues/15344, https://github.com/ggml-org/llama.cpp/pull/15352), so this might not be needed for much longer.
