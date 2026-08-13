From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: use default configure script on windows
Date: Thu, 13 Aug 2026 14:18:21 +0000
Message-ID: <428871.rc3776155928@nixpkgs.nixlore.dev>
In-Reply-To: <428871.patch.785ec6b49ad9@nixpkgs.nixlore.dev>
References: <428871@nixpkgs.nixlore.dev> <428871.patch.785ec6b49ad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428871#discussion_r3776155928
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -69,15 +70,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    preConfigure = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
>      export CHOST=${stdenv.hostPlatform.config}
>    '';
>  
>    configureFlags = [
>      "--includedir=${placeholder "dev"}/include"
> -    "--sharedlibdir=${placeholder "out"}/lib"
> +    "--sharedlibdir=${placeholder "out"}/${if stdenv.hostPlatform.isWindows then "bin" else "lib"}"

Nice!
