From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abc-verifier, yosys, openroad: use external abc-verifier
Date: Mon, 09 Feb 2026 17:52:08 +0000
Message-ID: <487363.rc2783823607@nixpkgs.nixlore.dev>
In-Reply-To: <487363.rc2783797301@nixpkgs.nixlore.dev>
References: <487363@nixpkgs.nixlore.dev> <487363.rc2783797301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487363#discussion_r2783823607
X-GitHub-Login: gonsolo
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

I had to redo it a bit, for openroad, sorry about that @GaetanLepage! I'm running a (lengthy because of acl2) nix review now. I'll come back to your remarks but probably it will be a while.
