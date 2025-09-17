From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] garage_1: 1.2.0 -> 1.3.0
Date: Wed, 17 Sep 2025 14:41:25 +0000
Message-ID: <443762.patch.7ecb5e0b29b3@nixpkgs.nixlore.dev>
In-Reply-To: <443762@nixpkgs.nixlore.dev>
References: <443762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443762/commits/7ecb5e0b29b395c3d2ddd435c0af53ab0ff464b9
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.deuxfleurs.fr/Deuxfleurs/garage/releases/tag/v1.3.0
(cherry picked from commit 911f08c84b81a97ad3bbcb749a9ee2aef646848f)
---
 pkgs/tools/filesystems/garage/default.nix | 14 ++++++--------
 pkgs/top-level/all-packages.nix           |  2 +-
 2 files changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index c214247a9f95..8bef963c9715 100644
--- a/pkgs/tools/filesystems/garage/default.nix
+++ b/pkgs/tools/filesystems/garage/default.nix
@@ -89,9 +89,7 @@ let
         "k2v::poll::test_poll_item"
       ];
 
-      passthru.tests =
-        lib.optionalAttrs (lib.versionAtLeast version "1")
-          nixosTests."garage_${lib.versions.major version}";
+      passthru.tests = nixosTests."garage_${lib.versions.major version}";
 
       meta = {
         description = "S3-compatible object store for small self-hosted geo-distributed deployments";
@@ -130,10 +128,10 @@ rec {
     cargoPatches = [ ./update-time.patch ];
   };
 
-  garage_1_2_0 = generic {
-    version = "1.2.0";
-    hash = "sha256-JoOwCbChSL7mjegnLHOH2Abfmsnw9BwNsjFj7nqBN6o=";
-    cargoHash = "sha256-vcvD0Fn/etnAuXrM3+rj16cqpEmW2nzRmrjXsftKTFE=";
+  garage_1_3_0 = generic {
+    version = "1.3.0";
+    hash = "sha256-6w+jun0UmQHmoXcokGpPM95BbQyOKefTeAelAFKxNCM=";
+    cargoHash = "sha256-mWLsOTWxzMdDfzEDu+WHJ12SVscEVfBVuOTVFbfnk0g=";
   };
 
   garage_2_0_0 = generic {
@@ -146,7 +144,7 @@ rec {
 
   garage_0_9 = garage_0_9_4;
 
-  garage_1_x = garage_1_2_0;
+  garage_1_x = garage_1_3_0;
   garage_1 = garage_1_x;
 
   garage_2 = garage_2_0_0;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index afdaf0c09f04..7c6636166c89 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3043,7 +3043,7 @@ with pkgs;
     garage_0_9
     garage_0_8_7
     garage_0_9_4
-    garage_1_2_0
+    garage_1_3_0
     garage_1_x
     garage_1
 
