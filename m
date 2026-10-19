From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl2-compat: explicitly configure value of x11 support
Date: Mon, 19 Oct 2026 17:13:30 +0000
Message-ID: <575358.rc4316666670@nixpkgs.nixlore.dev>
In-Reply-To: <575358.patch.a8687be54906@nixpkgs.nixlore.dev>
References: <575358@nixpkgs.nixlore.dev> <575358.patch.a8687be54906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575358#discussion_r4316666670
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl2-compat/package.nix b/pkgs/by-name/sd/sdl2-compat/package.nix
> @@ -65,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "SDL2COMPAT_TESTS" finalAttrs.finalPackage.doCheck)
>      (lib.cmakeFeature "CMAKE_INSTALL_RPATH" (lib.makeLibraryPath [ sdl3' ]))
>      (lib.cmakeFeature "CMAKE_BUILD_RPATH" (lib.makeLibraryPath [ sdl3' ]))
> +    (lib.cmakeBool "SDL2COMPAT_X11" x11Support)

on by default already

https://github.com/libsdl-org/sdl2-compat/blob/13f4d47549aa721a19641d8be8269e23baf76147/CMakeLists.txt#L90

LGTM
