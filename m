From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] desync: 1.1.4 -> 1.1.5
Date: Sun, 18 Oct 2026 04:18:50 +0000
Message-ID: <575484.patch.d0db9126cfbf@nixpkgs.nixlore.dev>
In-Reply-To: <575484@nixpkgs.nixlore.dev>
References: <575484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575484/commits/d0db9126cfbf153e5533e26875436e0a08976f8d
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: R. RyanTM <ryantm-bot@ryantm.com>
---
 pkgs/by-name/de/desync/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/de/desync/package.nix b/pkgs/by-name/de/desync/package.nix
index ee2d7319f5b5..3eaab33e083c 100644
--- a/pkgs/by-name/de/desync/package.nix
+++ b/pkgs/by-name/de/desync/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "desync";
-  version = "1.1.4";
+  version = "1.1.5";
 
   src = fetchFromGitHub {
     owner = "folbricht";
     repo = "desync";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ORFIGjQD0S7RPgWJqDwPH2wI6Dnv4LvOZ0tMHpOtvPM=";
+    hash = "sha256-WPhxXHB4d+yGX/94GwEJa3HEYZhIq7ncDEMd+NeY7bQ=";
   };
 
   vendorHash = "sha256-08LGC+N0NjUAjo9b5JhKNr46CuIXMz/erw2RPRU17xo=";
@@ -29,8 +29,11 @@ buildGoModule (finalAttrs: {
   checkFlags =
     let
       skippedTests = lib.optionals stdenv.hostPlatform.isDarwin [
-        "TestS3StoreGetChunk/fail" # sendfile is not permitted in Darwin sandbox
-        "TestS3StoreGetChunk/recover" # sendfile is not permitted in Darwin sandbox
+        # sendfile(2) does not work with __darwinAllowLocalNetworking, see NixOS/nix#16632
+        "TestExtractAdaptiveConcurrency"
+        "TestExtractAdaptiveNextToFixedStore"
+        "TestS3StoreGetChunk/fail"
+        "TestS3StoreGetChunk/recover"
       ];
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
