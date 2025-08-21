From: "b521f771d8991e6f1d8e65ae05a8d783" <177119872+b521f771d8991e6f1d8e65ae05a8d783@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/41] Update package.nix
Date: Thu, 21 Aug 2025 11:31:23 +0000
Message-ID: <435551.patch.9dbc3b606dd4@nixpkgs.nixlore.dev>
In-Reply-To: <435551@nixpkgs.nixlore.dev>
References: <435551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435551/commits/9dbc3b606dd4f021ef19757d3b8c4ce1cecdafb1
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnustep-base-gcc/package.nix | 88 +++++++++++++++++++-
 1 file changed, 84 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gn/gnustep-base-gcc/package.nix b/pkgs/by-name/gn/gnustep-base-gcc/package.nix
index 3637f23d4d49..7858357824f7 100644
--- a/pkgs/by-name/gn/gnustep-base-gcc/package.nix
+++ b/pkgs/by-name/gn/gnustep-base-gcc/package.nix
@@ -1,25 +1,105 @@
 {
   lib,
   gobjcStdenv,
+  fetchpatch,
+  fetchzip,
+  aspell,
+  audiofile,
+  binutils-unwrapped,
+  cups,
+  giflib,
+  gmp,
   gnustep-make-gcc,
-  gnustep-base,
+  gnutls,
+  icu,
+  libffi,
+  libgcrypt,
+  libiberty,
+  libiconv,
+  libjpeg,
+  libpng,
+  libtiff,
+  libxml2,
+  libxslt,
+  pkg-config,
+  portaudio,
+  wrapGNUstepAppsHook,
+  gnustep-base
 }:
 
 gobjcStdenv.mkDerivation (finalAttrs: {
   pname = "gnustep-base-gcc";
-  inherit (gnustep-base) version src outputs nativeBuildInputs buildInputs propagatedBuildInputs patches;
+  inherit (gnustep-base) version src;
+
+  outputs = [
+    "out"
+    "dev"
+    "lib"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGNUstepAppsHook
+  ];
 
   propagatedNativeBuildInputs = [
     gnustep-make-gcc
   ];
 
+  propagatedBuildInputs = [
+    aspell
+    audiofile
+    binutils-unwrapped
+    cups
+    giflib
+    gmp
+    gnutls
+    icu
+    libffi
+    libgcrypt
+    libiberty
+    libiconv
+    libjpeg
+    libpng
+    libtiff
+    libxml2
+    libxslt
+    portaudio
+  ];
+
+  patches = [
+    ../gnustep-base/fixup-paths.patch
+    # https://github.com/gnustep/libs-base/issues/212 / https://www.sogo.nu/bugs/view.php?id=5416#c15585
+    (fetchpatch {
+      url = "https://github.com/gnustep/libs-base/commit/bd5f2909e6edc8012a0a6e44ea1402dfbe1353a4.patch";
+      revert = true;
+      sha256 = "02awigkbhqa60hfhqfh2wjsa960y3q6557qck1k2l231piz2xasa";
+    })
+    # https://github.com/gnustep/libs-base/issues/294
+    (fetchpatch {
+      url = "https://github.com/gnustep/libs-base/commit/37913d006d96a6bdcb963f4ca4889888dcce6094.patch";
+      sha256 = "PyOmzRIirSKG5SQY+UwD6moCidPb8PXCx3aFgfwxsXE=";
+    })
+    # https://github.com/gnustep/libs-base/pull/334
+    (fetchpatch {
+      url = "https://github.com/gnustep/libs-base/commit/b4feee311f2beaf499a5742967213f523de30f16.patch";
+      excludes = [ "ChangeLog" ];
+      hash = "sha256-r0qpxjpEM6y+F/gju6JhpDNxnFJNHFG/mt3NmC1hWrs=";
+    })
+  ];
+
   meta = {
-    inherit (gnustep-base.meta) changelog homepage license platforms;
-    description = "Implementation of AppKit and Foundation libraries of OPENSTEP and Cocoa (GCC Environment)";
+    changelog = "https://github.com/gnustep/libs-base/releases/tag/base-${
+      builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
+    }";
+    description = "Implementation of AppKit and Foundation libraries of OPENSTEP and Cocoa";
+    homepage = "https://gnustep.github.io/";
+    license = lib.licenses.lgpl2Plus;
     maintainers = with lib.maintainers; [
       ashalkhakov
       dblsaiko
       matthewbauer
     ];
+    platforms = lib.platforms.linux;
   };
 })
