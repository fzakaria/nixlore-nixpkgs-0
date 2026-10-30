From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/23] liberasurecode: 1.6.5 -> 1.8.0
Date: Fri, 30 Oct 2026 11:21:39 +0000
Message-ID: <580938.patch.009f687478b9@nixpkgs.nixlore.dev>
In-Reply-To: <580938@nixpkgs.nixlore.dev>
References: <580938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580938/commits/009f687478b957bd217a6f849cf5017f9cd9aed0
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/liberasurecode/compare/1.6.5...1.8.0
---
 pkgs/by-name/li/liberasurecode/package.nix | 30 +++++++++++++++-------
 1 file changed, 21 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/liberasurecode/package.nix b/pkgs/by-name/li/liberasurecode/package.nix
index b908d68498d0..20d90cecd028 100644
--- a/pkgs/by-name/li/liberasurecode/package.nix
+++ b/pkgs/by-name/li/liberasurecode/package.nix
@@ -11,7 +11,10 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "liberasurecode";
-  version = "1.6.5";
+  version = "1.8.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   outputs = [
     "out"
@@ -23,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "openstack";
     repo = "liberasurecode";
     tag = finalAttrs.version;
-    hash = "sha256-242p6lyLM+0UpuYvQqz87Z1S0oayxGXz7CZJW7fbgBk=";
+    hash = "sha256-y1xdirwu7vgIICnL30R3XJmCym4pjvVf0N9L4g6gyCg=";
   };
 
   postPatch = ''
@@ -47,15 +50,24 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-doxygen"
   ];
 
-  postInstall = ''
-    # remove useless man pages about directories
-    rm doc/man/man*/_*
-    # avoid installing doc/man/man3/noname
-    installManPage doc/man/man*/*.*
+  # Required to link the test programs
+  dontDisableStatic = true;
 
-    moveToOutput share/liberasurecode/ $doc
-  '';
+  postInstall =
+    lib.optionalString (!stdenv.hostPlatform.isStatic) ''
+      rm $out/lib/*.a
+    ''
+    + ''
+      # remove useless man pages about directories
+      rm doc/man/man*/_*
+      # avoid installing doc/man/man3/noname
+      installManPage doc/man/man*/*.*
+
+      moveToOutput share/liberasurecode/ $doc
+    '';
 
+  # Backends are loaded with dlopen
+  doCheck = !stdenv.hostPlatform.isStatic;
   checkTarget = "test";
 
   passthru.tests.pkg-config = testers.hasPkgConfigModules {
