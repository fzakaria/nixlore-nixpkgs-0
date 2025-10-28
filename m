From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gargoyle: fix build with cmake4
Date: Tue, 28 Oct 2025 23:18:59 +0000
Message-ID: <454189.rc2471321116@nixpkgs.nixlore.dev>
In-Reply-To: <454189.rc2471266035@nixpkgs.nixlore.dev>
References: <454189@nixpkgs.nixlore.dev> <454189.rc2471266035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454189#discussion_r2471321116
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gargoyle/package.nix b/pkgs/by-name/ga/gargoyle/package.nix
> @@ -42,6 +42,9 @@ stdenv.mkDerivation rec {
>      substituteInPlace garglk/garglk.pc.in \
>        --replace "\''${prefix}/@CMAKE_INSTALL_LIBDIR@" "@CMAKE_INSTALL_FULL_LIBDIR@" \
>        --replace "\''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@" "@CMAKE_INSTALL_FULL_INCLUDEDIR@"
> +
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "cmake_minimum_required(VERSION 3.3)" "cmake_minimum_required(VERSION 3.10)"

Thank you! Applied it.
