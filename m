From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abc-verifier, yosys, openroad: use external abc-verifier
Date: Mon, 09 Feb 2026 17:45:50 +0000
Message-ID: <487363.rc2783797301@nixpkgs.nixlore.dev>
In-Reply-To: <487363.patch.12d4df91bdfb@nixpkgs.nixlore.dev>
References: <487363@nixpkgs.nixlore.dev> <487363.patch.12d4df91bdfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487363#discussion_r2783797301
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ab/abc-verifier/package.nix b/pkgs/by-name/ab/abc-verifier/package.nix
> @@ -17,21 +16,36 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    "CC=${stdenv.cc.targetPrefix}gcc"
> +    "CXX=${stdenv.cc.targetPrefix}g++"
>    ];
>  
> +  buildPhase = ''
> +    runHook preBuild
> +    # Build both the 'abc' executable and the 'libabc.a' static library
> +    make -j$NIX_BUILD_CORES $makeFlags abc libabc.a

Have you tried adding `"abc" "libabc.a"` to `makeFlags` instead?
