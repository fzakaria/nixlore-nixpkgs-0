From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Sun, 01 Nov 2026 18:08:40 +0000
Message-ID: <581583.rc4436768971@nixpkgs.nixlore.dev>
In-Reply-To: <581583.patch.e688f88e8471@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev> <581583.patch.e688f88e8471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#discussion_r4436768971
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pomodoro/package.nix b/pkgs/by-name/po/pomodoro/package.nix
> @@ -16,15 +16,18 @@ rustPlatform.buildRustPackage {
>      sha256 = "sha256-ZA1q1YVJcdSUF9NTikyT3vrRnqbsu5plzRI2gMu+qnQ=";
>    };
>  
> +  preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    export CLANG_MODULE_CACHE_PATH="$TMPDIR/clang-module-cache"
> +    mkdir -p "$CLANG_MODULE_CACHE_PATH"
> +  '';
> +

Nice!
