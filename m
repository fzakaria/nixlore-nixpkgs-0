From: "Nathan Mills" <38995150+Quipyowert2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pioneer: 20260203 -> 20260907
Date: Sun, 13 Sep 2026 19:33:48 +0000
Message-ID: <562992.patch.4932f3ffac42@nixpkgs.nixlore.dev>
In-Reply-To: <562992@nixpkgs.nixlore.dev>
References: <562992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562992/commits/4932f3ffac42943bc88009d4f803103773ee865c
X-GitHub-Login: Quipyowert2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pioneerspacesim/pioneer/releases/20260907
---
 pkgs/by-name/pi/pioneer/package.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pi/pioneer/package.nix b/pkgs/by-name/pi/pioneer/package.nix
index 87a8dd2571e3..94aeaa7816d9 100644
--- a/pkgs/by-name/pi/pioneer/package.nix
+++ b/pkgs/by-name/pi/pioneer/package.nix
@@ -16,28 +16,22 @@
   libx11,
   lua5_2,
   libgbm,
+  openal-soft,
   SDL2,
   SDL2_image,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pioneer";
-  version = "20260203";
+  version = "20260907";
 
   src = fetchFromGitHub {
     owner = "pioneerspacesim";
     repo = "pioneer";
     rev = finalAttrs.version;
-    hash = "sha256-rffm5i8yHy8WXij8PGbBegA6uJ5B3ACpT7Wf9cWHfs4=";
+    hash = "sha256-2r8D2TbbxCiBN6CmBTT64C1Dc+/NhcZfSW7W1BfxUSE=";
   };
 
-  postPatch = ''
-    substituteInPlace contrib/lz4/CMakeLists.txt \
-      --replace-fail 'cmake_minimum_required(VERSION 3.5)' 'cmake_minimum_required(VERSION 3.13)'
-    substituteInPlace contrib/nanosockets/CMakeLists.txt \
-      --replace-fail 'cmake_minimum_required(VERSION 3.5)' 'cmake_minimum_required(VERSION 3.13)'
-  '';
-
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -55,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     lua5_2
     libgbm
+    openal-soft
     SDL2
     SDL2_image
   ];
