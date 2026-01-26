From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] garage_2: 2.1.0 -> 2.2.0
Date: Mon, 26 Jan 2026 17:23:11 +0000
Message-ID: <484086.patch.701182feedd3@nixpkgs.nixlore.dev>
In-Reply-To: <484086@nixpkgs.nixlore.dev>
References: <484086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484086/commits/701182feedd33edc128e6b0edd77f9ab3c2a7003
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.deuxfleurs.fr/Deuxfleurs/garage/releases/tag/v2.2.0
(cherry picked from commit 6782b59e9f2cb540102468d5a796cc40e51ae636)
---
 pkgs/tools/filesystems/garage/default.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index afca90bbf4ed..a7435e7207fd 100644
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
 
       OPENSSL_NO_VENDOR = true;
 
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
