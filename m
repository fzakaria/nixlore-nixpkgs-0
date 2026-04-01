From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] obsidian: fix app icon for linux
Date: Wed, 01 Apr 2026 03:21:26 +0000
Message-ID: <505535.patch.7f8cc6d12899@nixpkgs.nixlore.dev>
In-Reply-To: <505535@nixpkgs.nixlore.dev>
References: <505535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505535/commits/7f8cc6d12899fb0d468deecd7eebf5922d2f741b
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obsidian/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
index e7c079d253e5..cf52493abe82 100644
--- a/pkgs/by-name/ob/obsidian/package.nix
+++ b/pkgs/by-name/ob/obsidian/package.nix
@@ -6,6 +6,8 @@
   electron,
   makeDesktopItem,
   imagemagick,
+  asar,
+  jq,
   autoPatchelfHook,
   writeScript,
   _7zz,
@@ -75,7 +77,19 @@ let
       autoPatchelfHook
       makeWrapper
       imagemagick
+      asar
+      jq
     ];
+
+    buildPhase = ''
+      runHook preBuild
+      asar extract resources/app.asar app
+      jq '.desktopName = "obsidian"' app/package.json > package.json
+      mv package.json app/package.json
+      asar pack app resources/app.asar
+      runHook postBuild
+    '';
+
     installPhase = ''
       runHook preInstall
       mkdir -p $out/bin
