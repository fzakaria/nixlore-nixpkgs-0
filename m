From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: fix darwin builds and unbreak (4/4)
Date: Wed, 04 Nov 2026 07:57:18 +0000
Message-ID: <581958.rc4465057097@nixpkgs.nixlore.dev>
In-Reply-To: <581958.patch.e8009eb98451@nixpkgs.nixlore.dev>
References: <581958@nixpkgs.nixlore.dev> <581958.patch.e8009eb98451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581958#discussion_r4465057097
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pomodoro/package.nix b/pkgs/by-name/po/pomodoro/package.nix
> @@ -16,15 +16,20 @@ rustPlatform.buildRustPackage {
> [...]
>    };
>  
> +  # the Darwin sandbox forbids writing to ~/.cache/clang, so we override CLANG_MODULE_CACHE_PATH
> +  # to our own temporary directory.
> +  preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    export CLANG_MODULE_CACHE_PATH="$TMPDIR/clang-module-cache"
> +    mkdir -p "$CLANG_MODULE_CACHE_PATH"
> +  '';

Ah, perhaps `writableTmpDirAsHomeHook` would be less brittle solution?
