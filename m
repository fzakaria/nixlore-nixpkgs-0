From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] worktrunk: move stale $HOME comment
Date: Mon, 31 Aug 2026 02:13:38 +0000
Message-ID: <558216.patch.172f42efb7c3@nixpkgs.nixlore.dev>
In-Reply-To: <558216@nixpkgs.nixlore.dev>
References: <558216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558216/commits/172f42efb7c3caf21c60da30a94b002d20026398
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/worktrunk/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/wo/worktrunk/package.nix b/pkgs/by-name/wo/worktrunk/package.nix
index 46c4653b75d6..a1ab063cf5bc 100644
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
