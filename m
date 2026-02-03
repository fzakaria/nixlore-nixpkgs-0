From: "Rohit1 Singh" <sinrohit@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chore(inkscape): move tutorials to its own output
Date: Tue, 03 Feb 2026 08:51:05 +0000
Message-ID: <486499.patch.f558fadecb5a@nixpkgs.nixlore.dev>
In-Reply-To: <486499@nixpkgs.nixlore.dev>
References: <486499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486499/commits/f558fadecb5ad1e944111700995f600ad467488c
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/graphics/inkscape/default.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
index 4b3ad8215705..deb1f1e18b26 100644
--- a/pkgs/applications/graphics/inkscape/default.nix
+++ b/pkgs/applications/graphics/inkscape/default.nix
@@ -78,6 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
   outputs = [
     "out"
     "man"
+    "tutorials"
   ];
 
   src = fetchurl {
@@ -177,11 +178,18 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # Make sure PyXML modules can be found at run-time.
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    for f in $out/lib/inkscape/*.dylib; do
-      ln -s $f $out/lib/$(basename $f)
-    done
-  '';
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      for f in $out/lib/inkscape/*.dylib; do
+        ln -s $f $out/lib/$(basename $f)
+      done
+    ''
+    +
+    # Move tutorials to their own output
+    ''
+      mkdir -p $tutorials/share/inkscape/
+      mv $out/share/inkscape/tutorials $tutorials/share/inkscape/
+    '';
 
   passthru = {
     tests = {
