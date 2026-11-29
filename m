From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lunar-client: 3.7.36 -> 3.8.2
Date: Sun, 29 Nov 2026 03:54:07 +0000
Message-ID: <594872.patch.8c58245cfdc5@nixpkgs.nixlore.dev>
In-Reply-To: <594872@nixpkgs.nixlore.dev>
References: <594872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594872/commits/8c58245cfdc55784e58c6592091dcbe9eb831b3b
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/lu/lunar-client/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lu/lunar-client/package.nix b/pkgs/by-name/lu/lunar-client/package.nix
index af676f28e0cc..acb281db9085 100644
--- a/pkgs/by-name/lu/lunar-client/package.nix
+++ b/pkgs/by-name/lu/lunar-client/package.nix
@@ -7,11 +7,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "lunarclient";
-  version = "3.7.36";
+  version = "3.8.2";
 
   src = fetchurl {
-    url = "https://launcher-releases.lunarclientprod.com/master/6e18b5a4f4ebbd4c7ecff572f1700cedce1f248bcb157adce5ec49be9e081a23/Lunar%20Client-3.7.36-ow.AppImage";
-    hash = "sha512-JQiDzDX1w6nQDbD8AZBF3JKC5kHS9dBH0TyVUiwphJ8QAYf2hlRAM7RmbW3s+m6bJz1Z437nRRsQjQyxmkFJOA==";
+    url = "https://launcher-releases.lunarclientprod.com/master/6e18b5a4f4ebbd4c7ecff572f1700cedce1f248bcb157adce5ec49be9e081a23/Lunar%20Client-3.8.2-ow.AppImage";
+    hash = "sha512-C3sYwSo0sij9p2WZnDB9JoH3ZmCTH1IJKasjtHXNfeDYjWyCKWIsq1oppRJ/0OJE9eOMyVAM7r0WJ8amncdR8Q==";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -22,7 +22,7 @@ appimageTools.wrapType2 (finalAttrs: {
     install -Dm444 ${finalAttrs.contents}/lunarclient.desktop -t $out/share/applications/
     install -Dm444 ${finalAttrs.contents}/lunarclient.png -t $out/share/icons
     substituteInPlace $out/share/applications/lunarclient.desktop \
-      --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=lunarclient'
+      --replace-fail 'Exec=AppRun %U' 'Exec=lunarclient %U'
   '';
 
   passthru.updateScript = ./update.sh;
