From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crossfire-client: drop
Date: Thu, 30 Jul 2026 02:01:52 +0000
Message-ID: <547280.patch.d8b5b8de508b@nixpkgs.nixlore.dev>
In-Reply-To: <547280@nixpkgs.nixlore.dev>
References: <547280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547280/commits/d8b5b8de508beac0bd21494ca913b82b135e6120
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

crossfire-client has a hard dependency on GTK2 (CMake will not get past
configuring without it, and there are no flags to disable it), which is
deprecated and being removed from Nixpkgs. it seems like we have
crossfire-jxclient which fills a similar niche.
---
 pkgs/by-name/cr/crossfire-client/package.nix | 73 --------------------
 pkgs/top-level/aliases.nix                   |  1 +
 2 files changed, 1 insertion(+), 73 deletions(-)
 delete mode 100644 pkgs/by-name/cr/crossfire-client/package.nix

diff --git a/pkgs/by-name/cr/crossfire-client/package.nix b/pkgs/by-name/cr/crossfire-client/package.nix
deleted file mode 100644
index ef821772ee61..000000000000
--- a/pkgs/by-name/cr/crossfire-client/package.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchgit,
-  cmake,
-  pkg-config,
-  perl,
-  vala,
-  gtk2,
-  pcre,
-  zlib,
-  libGL,
-  libGLU,
-  libpng,
-  fribidi,
-  harfbuzzFull,
-  libxdmcp,
-  libpthread-stubs,
-  util-linux,
-  curl,
-  SDL2,
-  SDL2_image,
-  SDL2_mixer,
-  libselinux,
-  libsepol,
-}:
-
-stdenv.mkDerivation {
-  pname = "crossfire-client";
-  version = "2025-01";
-
-  src = fetchgit {
-    url = "https://git.code.sf.net/p/crossfire/crossfire-client";
-    hash = "sha256-iFm9yVEIBwngr8/0f9TRS4Uw0hnjrW6ngMRfsWY6TX0=";
-    rev = "c69f578add358c1db567f6b46f532dd038d2ade0";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    perl
-    vala
-  ];
-  buildInputs = [
-    gtk2
-    pcre
-    zlib
-    libGL
-    libGLU
-    libpng
-    fribidi
-    harfbuzzFull
-    libpthread-stubs
-    libxdmcp
-    curl
-    SDL2
-    SDL2_image
-    SDL2_mixer
-    util-linux
-    libselinux
-    libsepol
-  ];
-  hardeningDisable = [ "format" ];
-
-  meta = {
-    description = "GTKv2 client for the Crossfire free MMORPG";
-    mainProgram = "crossfire-client-gtk2";
-    homepage = "http://crossfire.real-time.com/";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index fdf28bca49b5..32026cfc1b34 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -618,6 +618,7 @@ mapAliases {
   criticality-score = throw "'criticality-score' has been removed, as it is unmaintained upstream"; # Added 2026-02-18
   cromfs = throw "'cromfs' has been removed due to lack of fuse 3 support. You can try replacing it with dwarfs: https://github.com/mhx/dwarfs#with-cromfs"; # Added 2026-06-05
   cromite = throw "'cromite' has been removed from nixpkgs due to it not being maintained"; # Added 2025-06-12
+  crossfire-client = throw "'crossfire-client' has been removed as it depended on the deprecated GTK2 engine."; # Added 2026-07-30
   crossLibcStdenv = throw "'crossLibcStdenv' has been renamed to/replaced by 'stdenvNoLibc'"; # Converted to throw 2025-10-27
   cryfs = throw "'cryfs' has been removed as versions <2.x depend on FUSE 2, which is deprecated and is no longer available in Nixpkgs. 'cryfs' may be added again in the future once version 2.0.0 is stabilised. In the meantime, consider using 'gocryptfs'."; # Added 2026-07-12
   crystal_1_11 = throw "'crystal_1_11' has been removed as it is obsolete and no longer used in the tree. Consider using 'crystal' instead"; # Added 2025-09-04
