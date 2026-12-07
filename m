From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] desync: 1.1.5 -> 1.2.1
Date: Mon, 07 Dec 2026 06:31:04 +0000
Message-ID: <598629.patch.6d54dcdb599c@nixpkgs.nixlore.dev>
In-Reply-To: <598629@nixpkgs.nixlore.dev>
References: <598629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598629/commits/6d54dcdb599c20ce5a4b484d9cfa4f364226e44d
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/desync/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/de/desync/package.nix b/pkgs/by-name/de/desync/package.nix
index 3eaab33e083c..83818938fd77 100644
--- a/pkgs/by-name/de/desync/package.nix
+++ b/pkgs/by-name/de/desync/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "desync";
-  version = "1.1.5";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "folbricht";
     repo = "desync";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WPhxXHB4d+yGX/94GwEJa3HEYZhIq7ncDEMd+NeY7bQ=";
+    hash = "sha256-63W7Zz9xA/GYKqCNtuB9ZWZ0dMzfMdACZGJxPwRwEeI=";
   };
 
-  vendorHash = "sha256-08LGC+N0NjUAjo9b5JhKNr46CuIXMz/erw2RPRU17xo=";
+  vendorHash = "sha256-gsUOg8CfvxcKFrBMgCc9UImbhyGiB/XCwK5QDri7hiM=";
 
   ldflags = [ "-X main.version=${finalAttrs.src.tag}" ];
 
@@ -28,7 +28,11 @@ buildGoModule (finalAttrs: {
 
   checkFlags =
     let
-      skippedTests = lib.optionals stdenv.hostPlatform.isDarwin [
+      skippedTests = [
+        # "An error is expected but got nil" on btrfs/XFS, see folbricht/desync#469
+        "TestExtractWithInvalidSeeds/extract_with_corrupted_blob1_seed_and_a_valid_seed"
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
         # sendfile(2) does not work with __darwinAllowLocalNetworking, see NixOS/nix#16632
         "TestExtractAdaptiveConcurrency"
         "TestExtractAdaptiveNextToFixedStore"
