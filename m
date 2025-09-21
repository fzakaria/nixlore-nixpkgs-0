From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/26] python3Packages.pymeshlab: fix on darwin
Date: Sun, 21 Sep 2025 21:59:59 +0000
Message-ID: <445078.patch.034b8dd61516@nixpkgs.nixlore.dev>
In-Reply-To: <445078@nixpkgs.nixlore.dev>
References: <445078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445078/commits/034b8dd615162d9e5e46b7a470e62f35535f6a85
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/pymeshlab/default.nix            | 27 ++++++++++++++-----
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/graphics/pymeshlab/default.nix b/pkgs/applications/graphics/pymeshlab/default.nix
index 60c7132365ee..b6e0619e1c23 100644
--- a/pkgs/applications/graphics/pymeshlab/default.nix
+++ b/pkgs/applications/graphics/pymeshlab/default.nix
@@ -14,6 +14,7 @@
 
   # buildInputs
   libsForQt5,
+  llvmPackages,
   glew,
   vcg,
 }:
@@ -54,6 +55,9 @@ stdenv.mkDerivation (finalAttrs: {
     glew
     libsForQt5.qtbase
     vcg
+  ]
+  ++ lib.optionals stdenv.cc.isClang [
+    llvmPackages.openmp
   ];
 
   dontWrapQtApps = true;
@@ -63,13 +67,22 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # Get io & filter plugins from meshlab, to avoild render, decorate & edit ones
-  postInstall = ''
-    install -D -t $out/${python3Packages.python.sitePackages}/pymeshlab/lib/plugins \
-      ${meshlab}/lib/meshlab/plugins/libio_* \
-      ${meshlab}/lib/meshlab/plugins/libfilter_*
-  '';
-
-  postFixup = ''
+  postInstall =
+    let
+      plugins =
+        if stdenv.hostPlatform.isDarwin then
+          "Applications/meshlab.app/Contents/PlugIns"
+        else
+          "lib/meshlab/plugins";
+      pyPlugins = if stdenv.hostPlatform.isDarwin then "PlugIns" else "lib/plugins";
+    in
+    ''
+      install -D -t $out/${python3Packages.python.sitePackages}/pymeshlab/${pyPlugins} \
+        ${meshlab}/${plugins}/libio_* \
+        ${meshlab}/${plugins}/libfilter_*
+    '';
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     patchelf \
       --add-needed ${meshlab}/lib/meshlab/libmeshlab-common.so \
       $out/${python3Packages.python.sitePackages}/pymeshlab/pmeshlab.*.so
