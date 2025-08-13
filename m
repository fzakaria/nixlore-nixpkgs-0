From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelf: 0.15.0 -> 0.15.2
Date: Wed, 13 Aug 2025 18:31:43 +0000
Message-ID: <433210.rc2274295242@nixpkgs.nixlore.dev>
In-Reply-To: <433210.patch.0dc5987f3111@nixpkgs.nixlore.dev>
References: <433210@nixpkgs.nixlore.dev> <433210.patch.0dc5987f3111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433210#discussion_r2274295242
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/patchelf/default.nix b/pkgs/development/tools/misc/patchelf/default.nix
> @@ -25,11 +25,7 @@ stdenv.mkDerivation rec {
>    enableParallelBuilding = true;
>  
>    # fails 8 out of 24 tests, problems when loading libc.so.6
> -  doCheck =
> -    stdenv.name == "stdenv-linux"
> -    # test scripts require unprefixed bintools binaries
> -    # https://github.com/NixOS/patchelf/issues/417
> -    && stdenv.cc.targetPrefix == "";

I believe I have backported all the fixes for this to the testsuite.
