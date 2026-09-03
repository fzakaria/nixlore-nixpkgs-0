From: "Kajus Naujokaitis" <kajusn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tuned: 2.27.0 -> 2.28.0
Date: Thu, 03 Sep 2026 08:24:52 +0000
Message-ID: <559430.patch.0e471a9b5ec5@nixpkgs.nixlore.dev>
In-Reply-To: <559430@nixpkgs.nixlore.dev>
References: <559430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559430/commits/0e471a9b5ec5c562937a858e42082b923eaee5d8
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Kajus Naujokaitis <kajusn@gmail.com>
---
 pkgs/by-name/tu/tuned/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tu/tuned/package.nix b/pkgs/by-name/tu/tuned/package.nix
index 53dcd7d20ea1..6fd6df17ac4b 100644
--- a/pkgs/by-name/tu/tuned/package.nix
+++ b/pkgs/by-name/tu/tuned/package.nix
@@ -26,7 +26,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tuned";
-  version = "2.27.0";
+  version = "2.28.0";
 
   outputs = [
     "out"
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "redhat-performance";
     repo = "tuned";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PlF2T+EpveFkKPMU/6ZMXDO0q8Efzol4HJ4CX0wsBoY=";
+    hash = "sha256-WBQgtmlCbSUkeEtfYfCgf7kCCA9G+IZiWArOX9i/OH8=";
   };
 
   patches = [
@@ -63,6 +63,10 @@ stdenv.mkDerivation (finalAttrs: {
       $(find profiles/ -type f -executable -name '*.sh') \
       --replace-warn "/usr/share" "$out/share" \
       --replace-warn "/usr/lib" "$out/lib"
+
+    substituteInPlace tests/unit/test_functions.py \
+      --replace-fail "/bin/bash" "${stdenv.shell}" \
+      --replace-fail '"/bin/" + command' "shutil.which(command)"
   '';
 
   strictDeps = true;
