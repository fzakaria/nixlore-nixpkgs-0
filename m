From: "Danil Suetin" <suetin085@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud35Packages.apps.memories: init at 9.0.1
Date: Mon, 05 Oct 2026 20:28:29 +0000
Message-ID: <570614.patch.044e53e9ba28@nixpkgs.nixlore.dev>
In-Reply-To: <570614@nixpkgs.nixlore.dev>
References: <570614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570614/commits/044e53e9ba281623a303b675a9701e6cc43c31d8
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../servers/nextcloud/packages/apps/memories.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/memories.nix b/pkgs/servers/nextcloud/packages/apps/memories.nix
index 671462f80cf6..f519b20ba68c 100644
--- a/pkgs/servers/nextcloud/packages/apps/memories.nix
+++ b/pkgs/servers/nextcloud/packages/apps/memories.nix
@@ -1,6 +1,6 @@
 {
   stdenv,
-  buildGoModule,
+  buildGoLatestModule,
   exiftool,
   fetchurl,
   ffmpeg-headless,
@@ -16,13 +16,21 @@ let
       version = "7.8.2";
       appHash = "sha256-O59G5kUkYlYxr8p/vEqs3LqLRKJZbeEgDhdY5eHfnZg=";
       srcHash = "sha256-KyUfrKHnRO3lMin0seSNFRnRRTPo12NbbvbkSpxSMQE=";
+      vendorHash = null;
     };
     "33" = {
       version = "8.1.0";
       appHash = "sha256-SQ1gPdfICFqNBJM0dJOfKIJ/E1tBBcBQOjRdb/mKb04=";
       srcHash = "sha256-T0oz5d4kPX/Pm06vKGTrltUFd1pKccsz5IDjv/Vmuz0=";
+      vendorHash = null;
     };
     "34" = latestVersionForNc."33";
+    "35" = {
+      version = "9.0.1";
+      appHash = "sha256-xrGXpjBVvW4qtlrPynGh8c2ImmJ/u0itqHETZND0nzA=";
+      srcHash = "sha256-OLsA8wNZ7sbnGsUGJrq/Jtae74P3wraKgwlWR0ipQCY=";
+      vendorHash = "sha256-2MD8zRu2aLn2klqEgprr48rNNGvtj37JlKYHwbVioRg=";
+    };
   };
   currentVersionInfo =
     latestVersionForNc.${ncVersion}
@@ -35,9 +43,9 @@ let
     maintainers = with lib.maintainers; [ SuperSandro2000 ];
   };
 
-  go-vod = buildGoModule rec {
+  go-vod = buildGoLatestModule rec {
     pname = "go-vod";
-    inherit (currentVersionInfo) version;
+    inherit (currentVersionInfo) version vendorHash;
 
     src = fetchFromGitHub {
       owner = "pulsejet";
@@ -48,7 +56,7 @@ let
 
     sourceRoot = "${src.name}/go-vod";
 
-    vendorHash = null;
+    nativeCheckInputs = [ ffmpeg-headless ];
 
     meta = commonMeta // {
       description = "Extremely minimal on-demand video transcoding server in go";
