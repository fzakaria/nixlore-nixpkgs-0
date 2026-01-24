From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] garage_2: 2.1.0 -> 2.2.0
Date: Sat, 24 Jan 2026 19:12:58 +0000
Message-ID: <483438.patch.6782b59e9f2c@nixpkgs.nixlore.dev>
In-Reply-To: <483438@nixpkgs.nixlore.dev>
References: <483438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483438/commits/6782b59e9f2cb540102468d5a796cc40e51ae636
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.deuxfleurs.fr/Deuxfleurs/garage/releases/tag/v2.2.0
---
 pkgs/tools/filesystems/garage/default.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index 393fdd0cedcb..709ba647e060 100644
--- a/pkgs/tools/filesystems/garage/default.nix
+++ b/pkgs/tools/filesystems/garage/default.nix
@@ -6,6 +6,7 @@
   pkg-config,
   protobuf,
   cacert,
+  nix-update-script,
   nixosTests,
 }:
 let
@@ -47,7 +48,7 @@ let
 
       env.OPENSSL_NO_VENDOR = true;
 
-      # See https://git.deuxfleurs.fr/Deuxfleurs/garage/src/tag/v2.1.0/nix/compile.nix#L71-L78
+      # See https://git.deuxfleurs.fr/Deuxfleurs/garage/src/tag/v2.2.0/nix/compile.nix#L71-L78
       # on version changes for checking if changes are required here
       buildFeatures = [
         "bundled-libs"
@@ -63,7 +64,15 @@ let
         "telemetry-otlp"
       ];
 
-      passthru.tests = nixosTests."garage_${lib.versions.major version}";
+      passthru = {
+        tests = nixosTests."garage_${lib.versions.major version}";
+        updateScript = nix-update-script {
+          extraArgs = [
+            "--version-regex"
+            "v(${lib.versions.major version}\\.[0-9.]+)"
+          ];
+        };
+      };
 
       meta = {
         description = "S3-compatible object store for small self-hosted geo-distributed deployments";
@@ -90,9 +99,9 @@ rec {
   };
 
   garage_2 = generic {
-    version = "2.1.0";
-    hash = "sha256-GGwF6kVIJ7MPvO6VRj2ebquJEjJQBwpW18P6L2sGVDs=";
-    cargoHash = "sha256-0pT2fqseN1numJZdC0FFg1JXbDq1YmlmBPQVbOpxtkw=";
+    version = "2.2.0";
+    hash = "sha256-UaWHZPV0/Jgeiwvvr9V9Gqthn5KXErLx8gL4JdBRDVs=";
+    cargoHash = "sha256-U6Wipvlw3XdKUBNZMznENJ9m+9fzP9Nb6217+Kytu7s=";
   };
 
   garage = garage_1;
