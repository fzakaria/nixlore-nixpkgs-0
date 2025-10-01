From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] love_0_10: drop
Date: Wed, 01 Oct 2025 18:31:10 +0000
Message-ID: <447805.patch.2c9450ce60e0@nixpkgs.nixlore.dev>
In-Reply-To: <447805@nixpkgs.nixlore.dev>
References: <447805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447805/commits/2c9450ce60e06f5258c1cb05a7cdd19dbe32b344
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/development/interpreters/love/0.10.nix | 75 ---------------------
 pkgs/top-level/aliases.nix                  |  1 +
 pkgs/top-level/all-packages.nix             |  1 -
 3 files changed, 1 insertion(+), 76 deletions(-)
 delete mode 100644 pkgs/development/interpreters/love/0.10.nix

diff --git a/pkgs/development/interpreters/love/0.10.nix b/pkgs/development/interpreters/love/0.10.nix
deleted file mode 100644
index ef0ba19d8071..000000000000
--- a/pkgs/development/interpreters/love/0.10.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  SDL2,
-  libGLU,
-  libGL,
-  openal,
-  luajit,
-  freetype,
-  physfs,
-  libmodplug,
-  mpg123,
-  libvorbis,
-  libogg,
-  libtheora,
-  which,
-  autoconf,
-  automake,
-  libtool,
-  xorg,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "love";
-  version = "0.10.2";
-
-  src = fetchFromGitHub {
-    owner = "love2d";
-    repo = "love";
-    rev = version;
-    sha256 = "19yfmlcx6w8yi4ndm5lni8lrsvnn77bxw5py0dc293nzzlaqa9ym";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    autoconf
-    automake
-  ];
-  buildInputs = [
-    SDL2
-    xorg.libX11 # SDl2 optional depend, for SDL_syswm.h
-    libGLU
-    libGL
-    openal
-    luajit
-    freetype
-    physfs
-    libmodplug
-    mpg123
-    libvorbis
-    libogg
-    libtheora
-    which
-    libtool
-  ];
-
-  preConfigure = "$shell ./platform/unix/automagic";
-
-  configureFlags = [
-    "--with-lua=luajit"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-DluaL_reg=luaL_Reg"; # needed since luajit-2.1.0-beta3
-
-  meta = {
-    homepage = "https://love2d.org";
-    description = "Lua-based 2D game engine/scripting language";
-    mainProgram = "love";
-    license = lib.licenses.zlib;
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.raskin ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5267491438bc..a2c4ba871f24 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1014,6 +1014,7 @@ mapAliases {
   log4j-vuln-scanner = throw "'log4j-vuln-scanner' has been removed, as it was unmaintained upstream and no longer relevant given that the Log4Shell vulnerability has been fixed."; # Added 2025-11-15
   log4jcheck = throw "'log4jcheck' has been removed, as it was unmaintained upstream and no longer relevant given that the Log4Shell vulnerability has been fixed."; # Added 2025-11-15
   log4shell-detector = throw "'log4shell-detector' has been removed, as it was unmaintained upstream and no longer relevant given that the Log4Shell vulnerability has been fixed."; # Added 2025-11-15
+  love_0_10 = throw "'love_0_10' has been removed because it is obsolete"; # Added 2025-12-30
   lowPrio = warnAlias "'lowPrio' has been removed from pkgs, use `lib.lowPrio` instead" lib.lowPrio; # Added 2025-10-30
   LPCNet = throw "'LPCNet' has been renamed to/replaced by 'lpcnet'"; # Converted to throw 2025-10-27
   luci-go = throw "luci-go has been removed since it was unused and failing to build for 5 months"; # Added 2025-08-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f5c8e311f4ea..4cc7d045dfc5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5456,7 +5456,6 @@ with pkgs;
 
   lambda-lisp-blc = lambda-lisp;
 
-  love_0_10 = callPackage ../development/interpreters/love/0.10.nix { };
   love_11 = callPackage ../development/interpreters/love/11.nix { };
   love = love_11;
 
