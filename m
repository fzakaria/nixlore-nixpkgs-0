From: "RaHoni" <honisuess@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nextcloud{34,35}Packages.apps.memories: init at 11.0.2
Date: Tue, 03 Nov 2026 09:03:05 +0000
Message-ID: <582597.patch.8f0ca87428c1@nixpkgs.nixlore.dev>
In-Reply-To: <582597@nixpkgs.nixlore.dev>
References: <582597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582597/commits/8f0ca87428c1f956b49144f54ced65f2a8e716a7
X-GitHub-Login: RaHoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nextcloud/packages/apps/memories.nix        | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/memories.nix b/pkgs/servers/nextcloud/packages/apps/memories.nix
index 2c38ed499039..9a265d0dcc46 100644
--- a/pkgs/servers/nextcloud/packages/apps/memories.nix
+++ b/pkgs/servers/nextcloud/packages/apps/memories.nix
@@ -1,6 +1,6 @@
 {
   stdenv,
-  buildGoModule,
+  buildGo127Module,
   exiftool,
   fetchurl,
   ffmpeg-headless,
@@ -16,8 +16,15 @@ let
       version = "8.1.0";
       appHash = "sha256-SQ1gPdfICFqNBJM0dJOfKIJ/E1tBBcBQOjRdb/mKb04=";
       srcHash = "sha256-T0oz5d4kPX/Pm06vKGTrltUFd1pKccsz5IDjv/Vmuz0=";
+      vendorHash = null;
     };
-    "34" = latestVersionForNc."33";
+    "34" = {
+      version = "11.0.2";
+      appHash = "sha256-ygV6UFNKOr5zUaSPtwcH/wIf7hfxbzj4kUTFoM0sxD8=";
+      srcHash = "sha256-Fp9tgiyHXnqEsS4xA+eEDGkl0ouXQhnHQn5eETyot+c=";
+      vendorHash = "sha256-rEJXO55TKg3GMV5/5JQsRf0tktzNQovY9ONtDFuznqk=";
+    };
+    "35" = latestVersionForNc."34";
   };
   currentVersionInfo =
     latestVersionForNc.${ncVersion}
@@ -30,9 +37,9 @@ let
     maintainers = with lib.maintainers; [ SuperSandro2000 ];
   };
 
-  go-vod = buildGoModule rec {
+  go-vod = buildGo127Module rec {
     pname = "go-vod";
-    inherit (currentVersionInfo) version;
+    inherit (currentVersionInfo) version vendorHash;
 
     src = fetchFromGitHub {
       owner = "pulsejet";
@@ -43,7 +50,7 @@ let
 
     sourceRoot = "${src.name}/go-vod";
 
-    vendorHash = null;
+    nativeCheckInputs = [ ffmpeg-headless ];
 
     meta = commonMeta // {
       description = "Extremely minimal on-demand video transcoding server in go";
