From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2_gfx: 1.0.4 -> 1.1.0
Date: Wed, 18 Nov 2026 23:00:07 +0000
Message-ID: <588995.c6994142601@nixpkgs.nixlore.dev>
In-Reply-To: <588995@nixpkgs.nixlore.dev>
References: <588995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588995#issuecomment-6994142601
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a recipe which makes tuxpaint build:
```nix
{
  lib,
  SDL2,
  fetchFromGitHub,
  pkg-config,
  stdenv,
  testers,
  cmake,
  doxygen,
  graphviz,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "SDL2_gfx";
  version = "1.1.0";

  src = fetchFromGitHub {
    tag = "v${finalAttrs.version}";
    repo = "SDL2_gfx";
    owner = "ferzkopp";
    hash = "sha256-17HgBM58y4nah310uXcMLn9df2YUqjAdKWNc2m34gjA=";
  };

  # upstream is silly
  postPatch = ''
    substituteInPlace cmake/SDL2_gfx.pc.in \
      --replace-fail '=''${prefix}/@CMAKE_INSTALL_LIBDIR@' '=@CMAKE_INSTALL_FULL_LIBDIR@' \
      --replace-fail '=''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@' '=@CMAKE_INSTALL_FULL_INCLUDEDIR@'
  '';

  strictDeps = true;
  __structuredAttrs = true;

  nativeBuildInputs = [
    cmake
    SDL2
    pkg-config
    graphviz # dot
    doxygen
  ];

  buildInputs = [
    SDL2
  ];

  outputs = [
    "out"
    "dev"
  ];

  cmakeFlags = [
    (lib.cmakeBool "SDL2GFX_SHARED" (!stdenv.hostPlatform.isStatic))
    (lib.cmakeBool "SDL2GFX_STATIC" stdenv.hostPlatform.isStatic)
    (lib.cmakeBool "SDL2GFX_DEMOS" false)
    (lib.cmakeBool "SDL2GFX_BENCH" false)
    (lib.cmakeBool "SDL2GFX_DOCS" true)
    (lib.cmakeBool "SDL2GFX_TESTS" false) # needs SDL2::SDL2test
    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
  ];

  enableParallelBuilding = true;

  passthru = {
    tests.pkg-config = testers.hasPkgConfigModules {
      package = finalAttrs.finalPackage;
    };
  };

  meta = {
    homepage = "http://www.ferzkopp.net/wordpress/2016/01/02/sdl_gfx-sdl2_gfx/";
    description = "SDL graphics drawing primitives and support functions";
    longDescription = ''
      The SDL_gfx library evolved out of the SDL_gfxPrimitives code which
      provided basic drawing routines such as lines, circles or polygons and
      SDL_rotozoom which implemented a interpolating rotozoomer for SDL
      surfaces.

      The current components of the SDL_gfx library are:

      - Graphic Primitives (SDL_gfxPrimitives.h)
      - Rotozoomer (SDL_rotozoom.h)
      - Framerate control (SDL_framerate.h)
      - MMX image filters (SDL_imageFilter.h)
      - Custom Blit functions (SDL_gfxBlitFunc.h)

      The library is backwards compatible to the above mentioned code. Its is
      written in plain C and can be used in C++ code.
    '';
    license = lib.licenses.zlib;
    teams = [ lib.teams.sdl ];
    pkgConfigModules = [ "SDL2_gfx" ];
    inherit (SDL2.meta) platforms;
  };
})
```
However, i can't seem to fully figure out doc building. doxygen gets found, but no docs appear. We could either disable docs, or fix that, i guess. But not today.
