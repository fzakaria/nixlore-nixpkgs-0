From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] apptainer: merge passthru literal sets
Date: Tue, 03 Nov 2026 00:15:23 +0000
Message-ID: <582485.patch.a46861334e74@nixpkgs.nixlore.dev>
In-Reply-To: <582485@nixpkgs.nixlore.dev>
References: <582485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582485/commits/a46861334e742ad9476bd1425c25374328fbeb26
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apptainer/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ap/apptainer/package.nix b/pkgs/by-name/ap/apptainer/package.nix
index 18b2fc035545..19f5f801f191 100644
--- a/pkgs/by-name/ap/apptainer/package.nix
+++ b/pkgs/by-name/ap/apptainer/package.nix
@@ -116,14 +116,6 @@ buildGoModule (
     __structuredAttrs = true;
 
     passthru = {
-      inherit
-        enableSeccomp
-        enableSuid
-        externalLocalStateDir
-        removeCompat
-        starterSuidPath
-        ;
-      projectName = "apptainer";
     };
 
     nativeBuildInputs = [
@@ -279,7 +271,15 @@ buildGoModule (
     systemDefaultPath = lib.concatStringsSep ":" systemBinPaths;
     inputsDefaultPath = lib.makeBinPath finalAttrs.defaultPathInputs;
     passthru = {
-      inherit sourceFilesWithDefaultPaths;
+      inherit
+        enableSeccomp
+        enableSuid
+        externalLocalStateDir
+        removeCompat
+        sourceFilesWithDefaultPaths
+        starterSuidPath
+        ;
+      projectName = "apptainer";
       tests = {
         image-hello-cowsay = singularity-tools.buildImage {
           name = "hello-cowsay";
