From: "airone01" <airone01@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gravit: drop
Date: Thu, 08 Oct 2026 12:54:41 +0000
Message-ID: <571717.patch.6dda82bae07e@nixpkgs.nixlore.dev>
In-Reply-To: <571717@nixpkgs.nixlore.dev>
References: <571717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571717/commits/6dda82bae07e500fea09a04ffbcbeb3f200a92cb
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gravit/package.nix | 91 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 91 deletions(-)
 delete mode 100644 pkgs/by-name/gr/gravit/package.nix

diff --git a/pkgs/by-name/gr/gravit/package.nix b/pkgs/by-name/gr/gravit/package.nix
deleted file mode 100644
index 9f96fb30e3fc..000000000000
--- a/pkgs/by-name/gr/gravit/package.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  SDL,
-  SDL_ttf,
-  SDL_image,
-  libsm,
-  libice,
-  libGLU,
-  libGL,
-  libpng,
-  lua5_2_compat,
-  autoconf,
-  automake,
-  mesa,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gravit";
-  version = "0.5.1";
-
-  src = fetchFromGitHub {
-    owner = "gak";
-    repo = "gravit";
-    rev = finalAttrs.version;
-    hash = "sha256-JuqnLLD5+Ec8kQI0SK98V1O6TTbGM6+yKn5KCHe85eM=";
-  };
-
-  patches = [
-    # Pull fix pending upstream inclusion for -fno-common toolchains:
-    #   https://github.com/gak/gravit/pull/100
-    (fetchpatch {
-      name = "fno-common.patch";
-      url = "https://github.com/gak/gravit/commit/0f848834889212f16201fd404d2d5b9bb5b47d23.patch";
-      hash = "sha256-k1aMIg7idMt53o6dFgIKJflOMp0Jp5NwgWEijcIwXrQ=";
-    })
-  ];
-
-  buildInputs = [
-    libGLU
-    libGL
-    SDL
-    SDL_ttf
-    SDL_image
-    lua5_2_compat
-    libpng
-    libsm
-    libice
-  ];
-
-  nativeBuildInputs = [
-    autoconf
-    automake
-  ];
-
-  preConfigure = ''
-    ./autogen.sh
-
-    # Build fails on Linux with windres.
-    export ac_cv_prog_WINDRES=
-  '';
-
-  enableParallelBuilding = true;
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-DSDL_INCLUDE_GLU_H"
-  ];
-
-  meta = {
-    broken = (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
-    homepage = "https://github.com/gak/gravit";
-    description = "Beautiful OpenGL-based gravity simulator";
-    mainProgram = "gravit";
-    license = lib.licenses.gpl2Plus;
-
-    longDescription = ''
-      Gravit is a gravity simulator which runs under Linux, Windows and
-      macOS. It uses Newtonian physics using the Barnes-Hut N-body
-      algorithm. Although the main goal of Gravit is to be as accurate
-      as possible, it also creates beautiful looking gravity patterns.
-      It records the history of each particle so it can animate and
-      display a path of its travels. At any stage you can rotate your
-      view in 3D and zoom in and out.
-    '';
-
-    inherit (mesa.meta) platforms;
-    hydraPlatforms = lib.platforms.linux; # darwin times out
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c7805522365d..7c0d049dd26e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1129,6 +1129,7 @@ mapAliases {
   graphia = throw "'graphia' has been removed due to being unmaintained and broken"; # Added 2026-05-05
   graphite-gtk-theme = throw "'graphite-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   graphite-kde-theme = throw "'graphite-kde-theme' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
+  gravit = throw "'gravit' has been removed, as it has been unmaintained upstream since June 2022"; # Added 2026-10-11
   grepm = throw "'grepm' has been removed as it was unmaintained"; # Added 2026-09-20
   grig = throw "'grig' has been removed as it depended on the deprecated GTK 2 engine."; # Added 2026-08-14
   gringo = throw "'gringo' has been renamed to/replaced by 'clingo'"; # Converted to throw 2025-10-27
