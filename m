From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lincity: move to by-name, modernize
Date: Thu, 09 Oct 2025 14:29:49 +0000
Message-ID: <450319.patch.436d1c7b23c5@nixpkgs.nixlore.dev>
In-Reply-To: <450319@nixpkgs.nixlore.dev>
References: <450319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450319/commits/436d1c7b23c5eca826da99964e361caa6d082f90
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lincity/package.nix | 80 +++++++++++++++++++++++++++++
 pkgs/games/lincity/default.nix      | 80 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 -
 3 files changed, 80 insertions(+), 82 deletions(-)
 create mode 100644 pkgs/by-name/li/lincity/package.nix
 delete mode 100644 pkgs/games/lincity/default.nix

diff --git a/pkgs/by-name/li/lincity/package.nix b/pkgs/by-name/li/lincity/package.nix
new file mode 100644
index 000000000000..f029109c0109
--- /dev/null
+++ b/pkgs/by-name/li/lincity/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  libX11,
+  libXext,
+  xorgproto,
+  libICE,
+  libSM,
+  libpng12,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lincity";
+  version = "1.13.1";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/lincity/lincity-${finalAttrs.version}.tar.gz";
+    hash = "sha256-e0y9Ef/Uy+15oKrbJfKxw04lqCARgvuyWc4vRQ/lAV0=";
+  };
+
+  buildInputs = [
+    libICE
+    libpng12
+    libSM
+    libX11
+    libXext
+    xorgproto
+    zlib
+  ];
+
+  patches = [
+    (fetchpatch {
+      url = "https://sources.debian.net/data/main/l/lincity/1.13.1-13/debian/patches/extern-inline-functions-777982";
+      hash = "sha256-4LKZuUztvfOUhkKwjZJnku1yfBVSqT5Uybx8MPkftxk=";
+    })
+    (fetchpatch {
+      url = "https://sources.debian.net/data/main/l/lincity/1.13.1-13/debian/patches/clang-ftbfs-757859";
+      hash = "sha256-91mzptO37x1UfY6pa6CrEkSkfhu1KNJDqIB5zbi3GSU=";
+    })
+    (fetchpatch {
+      url = "https://sources.debian.org/data/main/l/lincity/1.13.1-16/debian/patches/fix-implicit-declarations-823432";
+      hash = "sha256-S9TQ7KcmGGsQeTKLXqF/9FDXv/+WjrEPL4ly7DSki1s=";
+    })
+    (fetchpatch {
+      url = "https://sources.debian.org/data/main/l/lincity/1.13.1-16/debian/patches/fix-implicit-function-declarations-1066295";
+      hash = "sha256-KlmXBWPI8lFWO8kPA78uG52DCs8NeGmNNFpZYfCwo5M=";
+    })
+    (fetchpatch {
+      url = "https://sources.debian.org/data/main/l/lincity/1.13.1-16/debian/patches/delay_timers";
+      hash = "sha256-IxstC74R7kige0ormFLGEj4uzbJt/b8bLmygheN08II=";
+    })
+    (fetchpatch {
+      url = "https://sources.debian.org/data/main/l/lincity/1.13.1-16/debian/patches/map-max-draw";
+      hash = "sha256-9qLPrmEKMMrSVwqtEvoiyjPPo1eLO3u6bCJslubmBJU=";
+    })
+  ];
+
+  # Workaround build failure on -fno-common toolchains like upstream
+  # gcc-10. Otherwise build fails as:
+  #   ld: modules/.libs/libmodules.a(rocket_pad.o):/build/lincity-1.13.1/modules/../screen.h:23:
+  #     multiple definition of `monthgraph_style'; ldsvguts.o:/build/lincity-1.13.1/screen.h:23: first defined here
+  env.NIX_CFLAGS_COMPILE = "-fcommon";
+
+  postPatch = ''
+    sed -e 's@\[MPS_INFO_CHARS\]@[MPS_INFO_CHARS+8]@' -i mps.c -i mps.h
+  '';
+
+  meta = {
+    description = "City simulation game";
+    mainProgram = "xlincity";
+    license = lib.licenses.gpl2Plus;
+    homepage = "https://sourceforge.net/projects/lincity";
+    maintainers = [ ];
+    # ../lcintl.h:14:10: fatal error: 'libintl.h' file not found
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+})
diff --git a/pkgs/games/lincity/default.nix b/pkgs/games/lincity/default.nix
deleted file mode 100644
index c7129e771ab6..000000000000
--- a/pkgs/games/lincity/default.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  libX11,
-  libXext,
-  xorgproto,
-  libICE,
-  libSM,
-  libpng12,
-  zlib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "lincity";
-  version = "1.13.1";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/lincity/${pname}-${version}.tar.gz";
-    sha256 = "0p81wl7labyfb6rgp0hi42l2akn3n7r2bnxal1wyvjylzw8vsk3v";
-  };
-
-  buildInputs = [
-    libICE
-    libpng12
-    libSM
-    libX11
-    libXext
-    xorgproto
-    zlib
-  ];
-
-  patches = [
-    (fetchpatch {
-      url = "https://sources.debian.net/data/main/l/lincity/1.13.1-13/debian/patches/extern-inline-functions-777982";
-      sha256 = "06dp3zwk0z5wr5a3xaaj2my75vcjcy98vc22hsag7ggd9jwrkcp0";
-    })
-    (fetchpatch {
-      url = "https://sources.debian.net/data/main/l/lincity/1.13.1-13/debian/patches/clang-ftbfs-757859";
-      sha256 = "098rnywcsyc0m11x4a5m3dza8i0jmfh6pacfgma1vvxpsfkb6ngp";
-    })
-    (fetchpatch {
-      url = "https://sources.debian.org/data/main/l/lincity/1.13.1-16/debian/patches/fix-implicit-declarations-823432";
-      hash = "sha256-S9TQ7KcmGGsQeTKLXqF/9FDXv/+WjrEPL4ly7DSki1s=";
-    })
-    (fetchpatch {
-      url = "https://sources.debian.org/data/main/l/lincity/1.13.1-16/debian/patches/fix-implicit-function-declarations-1066295";
-      hash = "sha256-KlmXBWPI8lFWO8kPA78uG52DCs8NeGmNNFpZYfCwo5M=";
-    })
-    (fetchpatch {
-      url = "https://sources.debian.org/data/main/l/lincity/1.13.1-16/debian/patches/delay_timers";
-      hash = "sha256-IxstC74R7kige0ormFLGEj4uzbJt/b8bLmygheN08II=";
-    })
-    (fetchpatch {
-      url = "https://sources.debian.org/data/main/l/lincity/1.13.1-16/debian/patches/map-max-draw";
-      hash = "sha256-9qLPrmEKMMrSVwqtEvoiyjPPo1eLO3u6bCJslubmBJU=";
-    })
-  ];
-
-  # Workaround build failure on -fno-common toolchains like upstream
-  # gcc-10. Otherwise build fails as:
-  #   ld: modules/.libs/libmodules.a(rocket_pad.o):/build/lincity-1.13.1/modules/../screen.h:23:
-  #     multiple definition of `monthgraph_style'; ldsvguts.o:/build/lincity-1.13.1/screen.h:23: first defined here
-  env.NIX_CFLAGS_COMPILE = "-fcommon";
-
-  postPatch = ''
-    sed -e 's@\[MPS_INFO_CHARS\]@[MPS_INFO_CHARS+8]@' -i mps.c -i mps.h
-  '';
-
-  meta = with lib; {
-    description = "City simulation game";
-    mainProgram = "xlincity";
-    license = licenses.gpl2Plus;
-    homepage = "https://sourceforge.net/projects/lincity";
-    maintainers = [ ];
-    # ../lcintl.h:14:10: fatal error: 'libintl.h' file not found
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9a1c7a5c4ce0..3a1d306c71e2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13499,8 +13499,6 @@ with pkgs;
 
   legendary-gl = python3Packages.callPackage ../games/legendary-gl { };
 
-  lincity = callPackage ../games/lincity { };
-
   lincity_ng = callPackage ../games/lincity/ng.nix {
     # https://github.com/lincity-ng/lincity-ng/issues/25
     physfs = physfs_2;
