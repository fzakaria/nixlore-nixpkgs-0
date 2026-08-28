From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] treewide: remove some superfluous definitions of CMAKE_BUILD_TYPE (just the trivial CMAKE_BUILD_TYPE=Release case)
Date: Fri, 28 Aug 2026 18:51:53 +0000
Message-ID: <557230.rc3883206904@nixpkgs.nixlore.dev>
In-Reply-To: <557230.r5054115631@nixpkgs.nixlore.dev>
References: <557230@nixpkgs.nixlore.dev> <557230.r5054115631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557230#discussion_r3883206904
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aeron-cpp/package.nix b/pkgs/by-name/ae/aeron-cpp/package.nix
> @@ -75,7 +75,6 @@ stdenv.mkDerivation {
>        cd cppbuild/Release
>        cmake \
>          -G "CodeBlocks - Unix Makefiles" \
> -        -DCMAKE_BUILD_TYPE=Release \

Uh oh, this one doesn't actually build with the cmake hook at all, instead manually invoking cmake+make. This bypasses the default build type definition in the hook. This package likely needs a one-over, but i understand that to be out of scope in this PR. Probably just remove this package from this PR for now tbh. The `mkdir`/`cd` should instead be `preConfigure`, while `ln`/`mkldir`/`cd` should be `preBuild`, leaving cmake+make invocation to their relevant hooks.

Vent: What a mess, who ever thought this was a good idea...!
