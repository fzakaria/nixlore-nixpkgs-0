From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] treewide: remove some superfluous definitions of CMAKE_BUILD_TYPE (just the trivial CMAKE_BUILD_TYPE=Release case)
Date: Fri, 28 Aug 2026 18:56:33 +0000
Message-ID: <557230.rc3883236548@nixpkgs.nixlore.dev>
In-Reply-To: <557230.r5054115631@nixpkgs.nixlore.dev>
References: <557230@nixpkgs.nixlore.dev> <557230.r5054115631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557230#discussion_r3883236548
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renode/package.nix b/pkgs/by-name/re/renode/package.nix
> @@ -152,7 +152,7 @@ buildDotnetModule rec {
>        fi
>  
>        SOURCE="${src}/src/Infrastructure/src/Emulator/Cores"
> -      CMAKE_CONF_FLAGS="-DTARGET_ARCH=$CORE -DTARGET_WORD_SIZE=$BITS -DCMAKE_BUILD_TYPE=Release -DCMAKE_LIBRARY_OUTPUT_DIRECTORY=$out/lib"

Again, not actually trivial, because again cmake is invoked manually, bypassing all the hook defaults. I hate this.

This one probably should use `$cmakeFlags` env var if it is set, then it'd get cmake flags as populated from nix. The endian if could be moved to nix, and so could the other flag definitions. But, again not actually a trivial usage and needs fixing. Probably in its own PR.
