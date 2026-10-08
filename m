From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] bazarr: unpin Python
Date: Thu, 08 Oct 2026 18:10:32 +0000
Message-ID: <571813.patch.10a3913ed535@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/10a3913ed535a2b25d198569e3c7a6d0bc8f67fb
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the 3.13 dependencies no longer build, and we really shouldn't
be doing this anyway.
---
 pkgs/by-name/ba/bazarr/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ba/bazarr/package.nix b/pkgs/by-name/ba/bazarr/package.nix
index fa97f688597d..fc109ebf8334 100644
--- a/pkgs/by-name/ba/bazarr/package.nix
+++ b/pkgs/by-name/ba/bazarr/package.nix
@@ -7,10 +7,10 @@
   nix-update-script,
   nixosTests,
   nodejs_24,
-  python313Packages,
+  python3Packages,
   unar,
 }:
-python313Packages.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "bazarr";
   version = "1.6.2";
 
@@ -21,7 +21,7 @@ python313Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-5bhNbLfuL1wzraO3UypRRstC1+ULTaFVNJC++Qov6AE=";
   };
 
-  dependencies = with python313Packages; [
+  dependencies = with python3Packages; [
     lxml
     numpy
     pillow
@@ -53,7 +53,7 @@ python313Packages.buildPythonApplication (finalAttrs: {
       }
     }" > $out/lib/bazarr/package_info
 
-    makeWrapper ${lib.getExe python313Packages.python} $out/bin/bazarr \
+    makeWrapper ${lib.getExe python3Packages.python} $out/bin/bazarr \
       --add-flags $out/lib/bazarr/bazarr.py \
       --prefix PATH : ${
         lib.makeBinPath [
@@ -61,7 +61,7 @@ python313Packages.buildPythonApplication (finalAttrs: {
           unar
         ]
       } \
-      --prefix PYTHONPATH : ${python313Packages.makePythonPath finalAttrs.passthru.dependencies} \
+      --prefix PYTHONPATH : ${python3Packages.makePythonPath finalAttrs.passthru.dependencies} \
       --set PYTHONNOUSERSITE true
 
     runHook postInstall
