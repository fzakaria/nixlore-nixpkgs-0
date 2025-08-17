From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper-cpp: fix builds with vulkanSupport
Date: Sun, 17 Aug 2025 03:12:06 +0000
Message-ID: <434368.rc2280702696@nixpkgs.nixlore.dev>
In-Reply-To: <434368.patch.12a442172323@nixpkgs.nixlore.dev>
References: <434368@nixpkgs.nixlore.dev> <434368.patch.12a442172323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434368#discussion_r2280702696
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

Currently I'm reusing the patch file from the `llama-cpp` package. Is that okay, or should `whisper-cpp` have its own copy?

**Edit**: Based on the response from `nixpkgs-vet`, I'm guessing that's a 'no' on referring to the file that way. How should I be handling it instead?
