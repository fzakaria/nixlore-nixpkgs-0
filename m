From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] nixos/tests/gitea: drop with lib
Date: Sat, 21 Nov 2026 21:00:35 +0000
Message-ID: <591472.patch.5b65c63af963@nixpkgs.nixlore.dev>
In-Reply-To: <591472@nixpkgs.nixlore.dev>
References: <591472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591472/commits/5b65c63af963c0ccfa43942801047368016b69f0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 321d4757f04d134ac020b78593901c6e39382524)
---
 nixos/tests/gitea.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/gitea.nix b/nixos/tests/gitea.nix
index 38dda81e0ce5..1efa986a4f7e 100644
--- a/nixos/tests/gitea.nix
+++ b/nixos/tests/gitea.nix
@@ -5,8 +5,6 @@
   ...
 }:
 
-with lib;
-
 let
   ## gpg --faked-system-time='20230301T010000!' --quick-generate-key snakeoil ed25519 sign
   signingPrivateKey = ''
@@ -30,9 +28,9 @@ let
   ];
   makeGiteaTest =
     type:
-    nameValuePair type (runTest {
+    lib.nameValuePair type (runTest {
       name = "${pkgs.gitea.pname}-${type}";
-      meta.maintainers = with maintainers; [
+      meta.maintainers = with lib.maintainers; [
         aanderse
         kolaente
       ];
@@ -186,4 +184,4 @@ let
     });
 in
 
-listToAttrs (map makeGiteaTest supportedDbTypes)
+lib.listToAttrs (map makeGiteaTest supportedDbTypes)
