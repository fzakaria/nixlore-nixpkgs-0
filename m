From: "b521f771d8991e6f1d8e65ae05a8d783" <177119872+b521f771d8991e6f1d8e65ae05a8d783@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/41] Update package.nix
Date: Thu, 21 Aug 2025 11:31:27 +0000
Message-ID: <435551.patch.9b75eec76e5a@nixpkgs.nixlore.dev>
In-Reply-To: <435551@nixpkgs.nixlore.dev>
References: <435551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435551/commits/9b75eec76e5a554b9e680bc9331be5df2fd1c8ff
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnustep-base-gcc/package.nix | 23 +-------------------
 1 file changed, 1 insertion(+), 22 deletions(-)

diff --git a/pkgs/by-name/gn/gnustep-base-gcc/package.nix b/pkgs/by-name/gn/gnustep-base-gcc/package.nix
index 80ef8a4980ee..a4c999b5b9b4 100644
--- a/pkgs/by-name/gn/gnustep-base-gcc/package.nix
+++ b/pkgs/by-name/gn/gnustep-base-gcc/package.nix
@@ -29,7 +29,7 @@
 
 gobjcStdenv.mkDerivation (finalAttrs: {
   pname = "gnustep-base-gcc";
-  inherit (gnustep-base) version src outputs patches;
+  inherit (gnustep-base) version src outputs patches propagatedBuildInputs;
 
 nativeBuildInputs = [
     pkg-config
@@ -40,27 +40,6 @@ nativeBuildInputs = [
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
   meta = {
     changelog = "https://github.com/gnustep/libs-base/releases/tag/base-${
       builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
