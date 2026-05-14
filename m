From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] yaziPlugins.compress: add meta.changelog
Date: Thu, 14 May 2026 13:56:33 +0000
Message-ID: <520106.patch.8ea34767f3ec@nixpkgs.nixlore.dev>
In-Reply-To: <520106@nixpkgs.nixlore.dev>
References: <520106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520106/commits/8ea34767f3ecd524dc25d1b6617fdaab85a4b596
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi/plugins/compress/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/compress/default.nix b/pkgs/by-name/ya/yazi/plugins/compress/default.nix
index b79a44d66447..f49d7ec84920 100644
--- a/pkgs/by-name/ya/yazi/plugins/compress/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/compress/default.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   mkYaziPlugin,
 }:
-mkYaziPlugin {
+mkYaziPlugin (finalAttrs: {
   pname = "compress.yazi";
   version = "0.6";
 
@@ -17,7 +17,8 @@ mkYaziPlugin {
   meta = {
     description = "Yazi plugin that compresses selected files to an archive";
     homepage = "https://github.com/KKV9/compress.yazi";
+    changelog = "https://github.com/KKV9/compress.yazi/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ eljamm ];
   };
-}
+})
