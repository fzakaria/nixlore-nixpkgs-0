From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] worktrunk: move stale $HOME comment
Date: Sat, 12 Sep 2026 04:16:30 +0000
Message-ID: <562465.patch.546a548f9d91@nixpkgs.nixlore.dev>
In-Reply-To: <562465@nixpkgs.nixlore.dev>
References: <562465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562465/commits/546a548f9d9131ad25bef5306aa4f6729265413d
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 172f42efb7c3caf21c60da30a94b002d20026398)
---
 pkgs/by-name/wo/worktrunk/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/wo/worktrunk/package.nix b/pkgs/by-name/wo/worktrunk/package.nix
index 87b84973cd96..309a803fd509 100644
--- a/pkgs/by-name/wo/worktrunk/package.nix
+++ b/pkgs/by-name/wo/worktrunk/package.nix
@@ -33,6 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     installShellFiles
     installAgentSkills
+    # wt reads config from $HOME when generating completions
     writableTmpDirAsHomeHook
   ];
 
@@ -43,8 +44,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installSkill skills/wt-switch-create worktrunk
   ''
   + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-
-    # wt reads config from $HOME; provide a throwaway dir so it doesn't fail.
     installShellCompletion --cmd wt \
       --bash <($out/bin/wt config shell completions bash) \
       --fish <($out/bin/wt config shell completions fish) \
