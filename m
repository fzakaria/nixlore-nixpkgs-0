From: "Ivan Petkov" <ivanppetkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] photoprism: include models in update scripts
Date: Fri, 31 Jul 2026 00:33:08 +0000
Message-ID: <547600.patch.4bd6e20c7d34@nixpkgs.nixlore.dev>
In-Reply-To: <547600@nixpkgs.nixlore.dev>
References: <547600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547600/commits/4bd6e20c7d34a337ff41e34db1e741f9a6779dbd
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/photoprism/package.nix | 30 +++++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ph/photoprism/package.nix b/pkgs/by-name/ph/photoprism/package.nix
index d218c04d695c..520d47462025 100644
--- a/pkgs/by-name/ph/photoprism/package.nix
+++ b/pkgs/by-name/ph/photoprism/package.nix
@@ -35,10 +35,28 @@ let
     { name, hash }:
     fetchzip {
       inherit hash;
-      url = "https://dl.photoprism.app/tensorflow/${name}.zip";
+      extension = "zip";
+      url = "https://dl.photoprism.app/tensorflow/${name}.zip?${version}";
       stripRoot = false;
     };
 
+  # NB: needs to be a derivation with a src attribute so the update script
+  # can ensure that these hashes remain up to date
+  wrapModelForUpdate =
+    src:
+    stdenv.mkDerivation {
+      inherit pname version src;
+
+      dontUnpack = true;
+      dontBuild = true;
+
+      installPhase = ''
+        mkdir $out
+      '';
+
+      passthru.updateScript = nix-update-script { };
+    };
+
   facenet = fetchModel {
     name = "facenet";
     hash = "sha256-aS5kkNhxOLSLTH/ipxg7NAa1w9X8iiG78jmloR1hpRo=";
@@ -100,6 +118,10 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     inherit backend frontend;
 
+    facenet = wrapModelForUpdate facenet;
+    nasnet = wrapModelForUpdate nasnet;
+    nsfw = wrapModelForUpdate nsfw;
+
     tests = {
       version = testers.testVersion { package = finalAttrs.finalPackage; };
       photoprism = nixosTests.photoprism;
@@ -111,6 +133,12 @@ stdenv.mkDerivation (finalAttrs: {
         "backend"
         "--subpackage"
         "frontend"
+        "--subpackage"
+        "facenet"
+        "--subpackage"
+        "nasnet"
+        "--subpackage"
+        "nsfw"
       ];
     };
   };
