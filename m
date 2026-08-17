From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: use default configure script on windows
Date: Mon, 17 Aug 2026 22:11:10 +0000
Message-ID: <428871.rc3799180824@nixpkgs.nixlore.dev>
In-Reply-To: <428871.rc3774288899@nixpkgs.nixlore.dev>
References: <428871@nixpkgs.nixlore.dev> <428871.rc3774288899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428871#discussion_r3799180824
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -116,7 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
>          [ "-static-libgcc" ] ++ lib.optional stdenv.hostPlatform.isCygwin "-DHAVE_UNISTD_H"
>        );
>      }
> -    // lib.optionalAttrs (stdenv.hostPlatform.linker == "lld") {
> +    // lib.optionalAttrs (stdenv.hostPlatform.linker == "lld" && !stdenv.hostPlatform.isWindows) {

I double checked and Darwin uses `cctools` rather than `lld` for its linker in our packages. So that's why you're not seeing the removal trigger a rebuild there.

As for the other systems listed in the PR, I don't have access to them. All of my Linux machines are `gcc` based, and I don't have GNU, Solaris, or BSD systems around to test a build. And, honestly, it doesn't seem right to stretch the blast radius of this change the build and behavior on those other platforms. Yes, removing the unconditional MinGW-only flags below are going to trigger a rebuild. But the resulting binaries will be the same as that flag only appears in the Windows-only makefile that this PR is replacing.

Asking me to expand the affect of this PR to actually change the behavior of linking on systems I can't access and which we can't even easily identify is more than I want to be responsible for. It changes this from an "enable MinGW" change to a bigger one and risks getting this change caught up in a reversion if someone wants to roll it back due to a bug cropping up elsewhere.

I would be happy to collaborate on a different PR later that is targeted at checking if this flag is entirely necessary now. But this isn't really the proper venue for hitting everything that might use `lld`.
