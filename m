From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] garage_1: 1.2.0 -> 1.3.0
Date: Tue, 16 Sep 2025 13:27:32 +0000
Message-ID: <443428.patch.911f08c84b81@nixpkgs.nixlore.dev>
In-Reply-To: <443428@nixpkgs.nixlore.dev>
References: <443428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443428/commits/911f08c84b81a97ad3bbcb749a9ee2aef646848f
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.deuxfleurs.fr/Deuxfleurs/garage/releases/tag/v1.3.0
---
 pkgs/tools/filesystems/garage/default.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index f28fb6b9cf9d..a8bbd3dc224a 100644
--- a/pkgs/tools/filesystems/garage/default.nix
+++ b/pkgs/tools/filesystems/garage/default.nix
@@ -82,9 +82,7 @@ let
         "k2v::poll::test_poll_item"
       ];
 
-      passthru.tests =
-        lib.optionalAttrs (lib.versionAtLeast version "1")
-          nixosTests."garage_${lib.versions.major version}";
+      passthru.tests = nixosTests."garage_${lib.versions.major version}";
 
       meta = {
         description = "S3-compatible object store for small self-hosted geo-distributed deployments";
@@ -104,10 +102,10 @@ let
     };
 in
 rec {
-  garage_1_2_0 = generic {
-    version = "1.2.0";
-    hash = "sha256-JoOwCbChSL7mjegnLHOH2Abfmsnw9BwNsjFj7nqBN6o=";
-    cargoHash = "sha256-vcvD0Fn/etnAuXrM3+rj16cqpEmW2nzRmrjXsftKTFE=";
+  garage_1 = generic {
+    version = "1.3.0";
+    hash = "sha256-6w+jun0UmQHmoXcokGpPM95BbQyOKefTeAelAFKxNCM=";
+    cargoHash = "sha256-mWLsOTWxzMdDfzEDu+WHJ12SVscEVfBVuOTVFbfnk0g=";
   };
 
   garage_2_0_0 = generic {
@@ -116,8 +114,6 @@ rec {
     cargoHash = "sha256-6VM/EesrUIaQOeDGqzb0kOqMz4hW7zBJUnaRQ9C3cqc=";
   };
 
-  garage_1 = garage_1_2_0;
-
   garage_2 = garage_2_0_0;
 
   garage = garage_1;
