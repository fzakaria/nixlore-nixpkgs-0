From: "b521f771d8991e6f1d8e65ae05a8d783" <177119872+b521f771d8991e6f1d8e65ae05a8d783@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/41] Update package.nix
Date: Thu, 21 Aug 2025 11:31:28 +0000
Message-ID: <435551.patch.78f253ada3a1@nixpkgs.nixlore.dev>
In-Reply-To: <435551@nixpkgs.nixlore.dev>
References: <435551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435551/commits/78f253ada3a127173b18734ded25b3d2a7001d84
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnustep-base-gcc/package.nix | 28 +++++++++++++++-----
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gn/gnustep-base-gcc/package.nix b/pkgs/by-name/gn/gnustep-base-gcc/package.nix
index a4c999b5b9b4..b108adddcc68 100644
--- a/pkgs/by-name/gn/gnustep-base-gcc/package.nix
+++ b/pkgs/by-name/gn/gnustep-base-gcc/package.nix
@@ -29,17 +29,33 @@
 
 gobjcStdenv.mkDerivation (finalAttrs: {
   pname = "gnustep-base-gcc";
-  inherit (gnustep-base) version src outputs patches propagatedBuildInputs;
-
-nativeBuildInputs = [
-    pkg-config
-    wrapGNUstepAppsHook
-  ];
+  inherit (gnustep-base) version src outputs patches nativeBuildInputs;
 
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
   meta = {
     changelog = "https://github.com/gnustep/libs-base/releases/tag/base-${
       builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
