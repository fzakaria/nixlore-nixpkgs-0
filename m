From: "alfarel" <alfarelcynthesis@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.pysdl3: move lib_ext definition to more granular scope
Date: Sun, 03 May 2026 23:27:47 +0000
Message-ID: <516273.patch.155db599e11a@nixpkgs.nixlore.dev>
In-Reply-To: <516273@nixpkgs.nixlore.dev>
References: <516273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516273/commits/155db599e11a5b9093f5794356707c0447597e66
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysdl3/default.nix           | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pysdl3/default.nix b/pkgs/development/python-modules/pysdl3/default.nix
index d9b6a1b2f5b5..054657c8bfb3 100644
--- a/pkgs/development/python-modules/pysdl3/default.nix
+++ b/pkgs/development/python-modules/pysdl3/default.nix
@@ -16,7 +16,6 @@
   sdl3-image,
 }:
 let
-  lib_ext = stdenv.hostPlatform.extensions.sharedLibrary;
   version = "0.9.11b1";
 
   # Arranging these as normal derivations allows the updater to function while still allowing easy access to the fod via the `src` attribute.
@@ -56,12 +55,16 @@ buildPythonPackage {
     cp ${docfile} source/sdl3/__doc__.py
   '';
 
-  postInstall = ''
-    mkdir $out/${python.sitePackages}/sdl3/bin
-    ln -s ${sdl3}/lib/libSDL3${lib_ext} -t $out/${python.sitePackages}/sdl3/bin
-    ln -s ${sdl3-ttf}/lib/libSDL3_ttf${lib_ext} -t $out/${python.sitePackages}/sdl3/bin
-    ln -s ${sdl3-image}/lib/libSDL3_image${lib_ext} -t $out/${python.sitePackages}/sdl3/bin
-  '';
+  postInstall =
+    let
+      lib_ext = stdenv.hostPlatform.extensions.sharedLibrary;
+    in
+    ''
+      mkdir $out/${python.sitePackages}/sdl3/bin
+      ln -s ${sdl3}/lib/libSDL3${lib_ext} -t $out/${python.sitePackages}/sdl3/bin
+      ln -s ${sdl3-ttf}/lib/libSDL3_ttf${lib_ext} -t $out/${python.sitePackages}/sdl3/bin
+      ln -s ${sdl3-image}/lib/libSDL3_image${lib_ext} -t $out/${python.sitePackages}/sdl3/bin
+    '';
 
   build-system = [
     setuptools-scm
