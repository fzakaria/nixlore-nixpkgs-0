From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmu: drop
Date: Sat, 04 Apr 2026 10:34:04 +0000
Message-ID: <506563.patch.6c6fb617eaff@nixpkgs.nixlore.dev>
In-Reply-To: <506563@nixpkgs.nixlore.dev>
References: <506563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506563/commits/6c6fb617eaffd3cbb5ea0ed75387d0b53c89b151
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build with GCC 15. I builds successfully with `-std=c17` but
then it fails to start with:

    gmu: Unknown parameter (-e). Try -h for help.

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/gm/gmu/package.nix | 72 ---------------------------------
 1 file changed, 72 deletions(-)
 delete mode 100644 pkgs/by-name/gm/gmu/package.nix

diff --git a/pkgs/by-name/gm/gmu/package.nix b/pkgs/by-name/gm/gmu/package.nix
deleted file mode 100644
index e3255c103b62..000000000000
--- a/pkgs/by-name/gm/gmu/package.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  SDL,
-  SDL_gfx,
-  SDL_image,
-  tremor,
-  flac,
-  mpg123,
-  libmikmod,
-  speex,
-  ncurses,
-  keymap ? "default",
-  conf ? "unknown",
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gmu";
-  version = "0.10.1";
-
-  src = fetchurl {
-    url = "https://wej.k.vu/files/gmu-${finalAttrs.version}.tar.gz";
-    sha256 = "03x0mc0xw2if0bpf0a15yprcyx1xccki039zvl2099dagwk6xskv";
-  };
-
-  patches = [
-    # pull pending upstream inclusion fix for ncurses-6.3:
-    #  https://github.com/jhe2/gmu/pull/7
-    (fetchpatch {
-      name = "ncurses-6.3.patch";
-      url = "https://github.com/jhe2/gmu/commit/c8b3a10afee136feb333754ef6ec26383b11072f.patch";
-      sha256 = "0xp2j3jp8pkmv6yvnzi378m2dylbfsaqrsrkw7hbxw6kglzj399r";
-    })
-
-    # pull upstream fix for -fno-common toolchains like
-    # upstream gcc-10 of clang-13.
-    (fetchpatch {
-      name = "fno-common.patch";
-      url = "https://github.com/jhe2/gmu/commit/b705209f08ddfda141ad358ccd0c3d2d099be5e6.patch";
-      sha256 = "1ci2b8kz3r58rzmivlfhqjmcgqwlkwlzzhnyxlk36vmk240a3gqq";
-    })
-  ];
-
-  buildInputs = [
-    SDL
-    SDL_gfx
-    SDL_image
-    tremor
-    flac
-    mpg123
-    libmikmod
-    speex
-    ncurses
-  ];
-
-  makeFlags = [ "PREFIX=$(out)" ];
-
-  postInstall = ''
-    cp ${keymap}.keymap $out/share/gmu/default.keymap
-    cp gmuinput.${conf}.conf $out/share/gmu/gmuinput.conf
-    mkdir -p $out/etc/gmu
-    cp gmu.${conf}.conf $out/etc/gmu/gmu.conf
-  '';
-
-  meta = {
-    homepage = "http://wejp.k.vu/projects/gmu";
-    description = "Open source music player for portable gaming consoles and handhelds";
-    license = lib.licenses.gpl2;
-  };
-})
