From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] yaziPlugins.sshfs: add meta.changelog
Date: Thu, 14 May 2026 13:56:32 +0000
Message-ID: <520106.patch.6d8af4f476bf@nixpkgs.nixlore.dev>
In-Reply-To: <520106@nixpkgs.nixlore.dev>
References: <520106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520106/commits/6d8af4f476bf70cf4a359214e03cb2f6d0f39695
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi/plugins/sshfs/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/sshfs/default.nix b/pkgs/by-name/ya/yazi/plugins/sshfs/default.nix
index 38278e8e4eb2..b2e8bffc6d6f 100644
--- a/pkgs/by-name/ya/yazi/plugins/sshfs/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/sshfs/default.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   mkYaziPlugin,
 }:
-mkYaziPlugin {
+mkYaziPlugin (finalAttrs: {
   pname = "sshfs.yazi";
   version = "2.1.0";
 
@@ -17,7 +17,8 @@ mkYaziPlugin {
   meta = {
     description = "Minimal SSHFS integration for the Yazi terminal file‑manager";
     homepage = "https://github.com/uhs-robert/sshfs.yazi";
+    changelog = "https://github.com/uhs-robert/sshfs.yazi/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ilosariph ];
   };
-}
+})
