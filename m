From: "b521f771d8991e6f1d8e65ae05a8d783" <177119872+b521f771d8991e6f1d8e65ae05a8d783@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/41] Update package.nix
Date: Thu, 21 Aug 2025 11:31:25 +0000
Message-ID: <435551.patch.8607a94bd709@nixpkgs.nixlore.dev>
In-Reply-To: <435551@nixpkgs.nixlore.dev>
References: <435551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435551/commits/8607a94bd7090a539460425e012d3dffe224e106
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnustep-base-gcc/package.nix | 28 +-------------------
 1 file changed, 1 insertion(+), 27 deletions(-)

diff --git a/pkgs/by-name/gn/gnustep-base-gcc/package.nix b/pkgs/by-name/gn/gnustep-base-gcc/package.nix
index 6bf5067d9453..9c35145d4334 100644
--- a/pkgs/by-name/gn/gnustep-base-gcc/package.nix
+++ b/pkgs/by-name/gn/gnustep-base-gcc/package.nix
@@ -29,38 +29,12 @@
 
 gobjcStdenv.mkDerivation (finalAttrs: {
   pname = "gnustep-base-gcc";
-  inherit (gnustep-base) version src outputs;
-
-  nativeBuildInputs = [
-    pkg-config
-    wrapGNUstepAppsHook
-  ];
+  inherit (gnustep-base) version src outputs nativeBuildInputs propagatedBuildInputs;
 
   propagatedNativeBuildInputs = [
     gnustep-make-gcc
   ];
 
-  propagatedBuildInputs = [
-    aspell
-    audiofile
-    binutils-unwrapped
-    cups
-    giflib
-    gmp
-    gnutls
-    icu
-    libffi
-    libgcrypt
-    libiberty
-    libiconv
-    libjpeg
-    libpng
-    libtiff
-    libxml2
-    libxslt
-    portaudio
-  ];
-
   patches = [
     ../gnustep-base/fixup-paths.patch
     # https://github.com/gnustep/libs-base/issues/212 / https://www.sogo.nu/bugs/view.php?id=5416#c15585
