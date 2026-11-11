From: =?utf-8?q?=E6=B3=A5=E9=B0=8D?= <Holiu618@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ytdownloader: 4.0.1 -> 4.1.0
Date: Wed, 11 Nov 2026 15:47:24 +0000
Message-ID: <586780.patch.f5d045345283@nixpkgs.nixlore.dev>
In-Reply-To: <586780@nixpkgs.nixlore.dev>
References: <586780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586780/commits/f5d04534528319870d70f75424b4d857feb80a0c
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aandrew-me/ytDownloader/compare/v4.0.1...v4.1.0
---
 pkgs/by-name/yt/ytdownloader/package.nix | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/yt/ytdownloader/package.nix b/pkgs/by-name/yt/ytdownloader/package.nix
index 32dfdd411444..dc4aadcbaf67 100644
--- a/pkgs/by-name/yt/ytdownloader/package.nix
+++ b/pkgs/by-name/yt/ytdownloader/package.nix
@@ -7,33 +7,29 @@
   ffmpeg-headless,
   yt-dlp,
   makeDesktopItem,
-  electron_43,
+  electron_44,
 }:
 let
-  electron = electron_43;
+  electron = electron_44;
 in
-buildNpmPackage rec {
+buildNpmPackage (finalAttrs: {
   pname = "ytDownloader";
-  version = "4.0.1";
+  version = "4.1.0";
 
   src = fetchFromGitHub {
     owner = "aandrew-me";
     repo = "ytDownloader";
-    tag = "v${version}";
-    hash = "sha256-chTaQ0nHTtdIhMo4GBSoQ6YbqDy8HNj190JNUt5nDiE=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XuJki4PyBIwOhIjIiiebHNry/OFGkyfG7wnVay4dToM=";
   };
 
-  npmDepsHash = "sha256-Czs09QnQ7lnNjgysvSb7TFKz6t8ChvoT+1KzHFJ87SA=";
+  npmDepsHash = "sha256-Pd52ytVwvrx+LmY67weqTWVWiIAdxkpTDnFVfN6VPc0=";
   makeCacheWritable = true;
 
   nativeBuildInputs = [
     copyDesktopItems
     makeWrapper
   ];
-  buildInputs = [
-    ffmpeg-headless
-    yt-dlp
-  ];
 
   desktopItems = [
     (makeDesktopItem {
@@ -85,4 +81,4 @@ buildNpmPackage rec {
     platforms = lib.platforms.all;
     mainProgram = "ytdownloader";
   };
-}
+})
