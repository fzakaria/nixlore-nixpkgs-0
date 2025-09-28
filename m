From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] love: modernize build system and fix darwin runtime issues
Date: Sun, 28 Sep 2025 07:22:48 +0000
Message-ID: <446288.rc2384808327@nixpkgs.nixlore.dev>
In-Reply-To: <446288.patch.e0d9e2328c7f@nixpkgs.nixlore.dev>
References: <446288@nixpkgs.nixlore.dev> <446288.patch.e0d9e2328c7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446288#discussion_r2384808327
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
> @@ -31,64 +30,110 @@ stdenv.mkDerivation rec {
> [...]
> +    "-DCMAKE_OSX_DEPLOYMENT_TARGET=10.13"
> +    # Make the installed binary find @rpath/*.dylib in $out/lib
> +    "-DCMAKE_MACOSX_RPATH=ON"
> +    "-DCMAKE_BUILD_WITH_INSTALL_RPATH=ON"
> +    "-DCMAKE_INSTALL_RPATH=@loader_path/../lib"
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
> +    "-DCMAKE_INSTALL_RPATH=\$ORIGIN/../lib"

use like `${placeholder "out"}/lib`
