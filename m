From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lincity-ng: move to by-name, modernize
Date: Thu, 09 Oct 2025 14:29:50 +0000
Message-ID: <450319.patch.9e538a05144d@nixpkgs.nixlore.dev>
In-Reply-To: <450319@nixpkgs.nixlore.dev>
References: <450319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450319/commits/9e538a05144d9d077065ea6312ae2cec613ad6c4
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lincity-ng/package.nix | 90 ++++++++++++++++++++++++++
 pkgs/games/lincity/ng.nix              | 85 ------------------------
 pkgs/top-level/aliases.nix             |  1 +
 pkgs/top-level/all-packages.nix        |  5 --
 4 files changed, 91 insertions(+), 90 deletions(-)
 create mode 100644 pkgs/by-name/li/lincity-ng/package.nix
 delete mode 100644 pkgs/games/lincity/ng.nix

diff --git a/pkgs/by-name/li/lincity-ng/package.nix b/pkgs/by-name/li/lincity-ng/package.nix
new file mode 100644
index 000000000000..d00a778bb8d2
--- /dev/null
+++ b/pkgs/by-name/li/lincity-ng/package.nix
@@ -0,0 +1,90 @@
+{
+  stdenv,
+  SDL2,
+  SDL2_gfx,
+  SDL2_image,
+  SDL2_mixer,
+  SDL2_ttf,
+  cmake,
+  fetchFromGitHub,
+  lib,
+  libGL,
+  libGLU,
+  libwebp,
+  libtiff,
+  libX11,
+  libxml2,
+  libxmlxx5,
+  libxslt,
+  physfs_2,
+  pkg-config,
+  xorgproto,
+  zlib,
+  gettext,
+  include-what-you-use,
+}:
+
+let
+  # https://github.com/lincity-ng/lincity-ng/issues/25
+  physfs = physfs_2;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lincity-ng";
+  version = "2.13.1";
+
+  src = fetchFromGitHub {
+    owner = "lincity-ng";
+    repo = "lincity-ng";
+    tag = "lincity-ng-${finalAttrs.version}";
+    hash = "sha256-ACJVhMq2IEJNrbAdmkgHxQV0uKSXpwR8a/5jcrQS+oI=";
+  };
+
+  hardeningDisable = [ "format" ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    gettext
+    include-what-you-use
+    libxml2
+  ];
+
+  buildInputs = [
+    SDL2
+    SDL2_gfx
+    SDL2_image
+    SDL2_mixer
+    SDL2_ttf
+    libGL
+    libGLU
+    libX11
+    libwebp
+    libtiff
+    libxmlxx5
+    libxml2
+    libxslt
+    physfs
+    xorgproto
+    zlib
+  ];
+
+  cmakeFlags = [
+    "-DLIBXML2_LIBRARY=${lib.getLib libxml2}/lib/libxml2${stdenv.hostPlatform.extensions.sharedLibrary}"
+    "-DLIBXML2_XMLCATALOG_EXECUTABLE=${lib.getBin libxml2}/bin/xmlcatalog"
+    "-DLIBXML2_XMLLINT_EXECUTABLE=${lib.getBin libxml2}/bin/xmllint"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "
+    -I${lib.getDev SDL2_image}/include/SDL2
+    -I${lib.getDev SDL2_mixer}/include/SDL2
+  ";
+
+  meta = {
+    description = "City building game";
+    mainProgram = "lincity-ng";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ raskin ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/games/lincity/ng.nix b/pkgs/games/lincity/ng.nix
deleted file mode 100644
index 851df1936a27..000000000000
--- a/pkgs/games/lincity/ng.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{
-  stdenv,
-  SDL2,
-  SDL2_gfx,
-  SDL2_image,
-  SDL2_mixer,
-  SDL2_ttf,
-  cmake,
-  fetchFromGitHub,
-  lib,
-  libGL,
-  libGLU,
-  libwebp,
-  libtiff,
-  libX11,
-  libxml2,
-  libxmlxx5,
-  libxslt,
-  physfs,
-  pkg-config,
-  xorgproto,
-  zlib,
-  gettext,
-  include-what-you-use,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "lincity-ng";
-  version = "2.13.1";
-
-  src = fetchFromGitHub {
-    owner = "lincity-ng";
-    repo = "lincity-ng";
-    rev = "lincity-ng-${finalAttrs.version}";
-    hash = "sha256-ACJVhMq2IEJNrbAdmkgHxQV0uKSXpwR8a/5jcrQS+oI=";
-  };
-
-  hardeningDisable = [ "format" ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    gettext
-    include-what-you-use
-    libxml2
-  ];
-
-  buildInputs = [
-    SDL2
-    SDL2_gfx
-    SDL2_image
-    SDL2_mixer
-    SDL2_ttf
-    libGL
-    libGLU
-    libX11
-    libwebp
-    libtiff
-    libxmlxx5
-    libxml2
-    libxslt
-    physfs
-    xorgproto
-    zlib
-  ];
-
-  cmakeFlags = [
-    "-DLIBXML2_LIBRARY=${lib.getLib libxml2}/lib/libxml2${stdenv.hostPlatform.extensions.sharedLibrary}"
-    "-DLIBXML2_XMLCATALOG_EXECUTABLE=${lib.getBin libxml2}/bin/xmlcatalog"
-    "-DLIBXML2_XMLLINT_EXECUTABLE=${lib.getBin libxml2}/bin/xmllint"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "
-    -I${lib.getDev SDL2_image}/include/SDL2
-    -I${lib.getDev SDL2_mixer}/include/SDL2
-  ";
-
-  meta = with lib; {
-    description = "City building game";
-    mainProgram = "lincity-ng";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ raskin ];
-    platforms = platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 166052187334..07523fecf88a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1443,6 +1443,7 @@ mapAliases {
   Literate = literate; # Added 2024-06-12
   littlenavmap = throw "littlenavmap has been removed as it depends on KDE Gear 5, which has reached EOL"; # Added 2025-08-20
   llama = walk; # Added 2023-01-23
+  lincity_ng = lib.warnOnInstantiate "lincity_ng has been renamed to lincity-ng" lincity-ng; # Added 2025-10-09
 
   # Linux kernels
   linux-rt_5_10 = linuxKernel.kernels.linux_rt_5_10;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3a1d306c71e2..c0cba39c6515 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13499,11 +13499,6 @@ with pkgs;
 
   legendary-gl = python3Packages.callPackage ../games/legendary-gl { };
 
-  lincity_ng = callPackage ../games/lincity/ng.nix {
-    # https://github.com/lincity-ng/lincity-ng/issues/25
-    physfs = physfs_2;
-  };
-
   liquidwar = callPackage ../games/liquidwar {
     guile = guile_2_0;
   };
