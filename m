From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydroxide: add updateScript
Date: Mon, 07 Dec 2026 21:50:31 +0000
Message-ID: <598954.patch.b267e73cd4f8@nixpkgs.nixlore.dev>
In-Reply-To: <598954@nixpkgs.nixlore.dev>
References: <598954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598954/commits/b267e73cd4f8f384ce26e650900f492aee0b9a7e
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The file has two hashes (src and vendorHash), so the r-ryantm bot could not update it without an updateScript. Also use tag and hash in fetchFromCodeberg, and add kamadorueda as maintainer.

Assisted-by: Claude Code
---
 pkgs/by-name/hy/hydroxide/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hydroxide/package.nix b/pkgs/by-name/hy/hydroxide/package.nix
index 7c9365dbbfba..39973d9061b6 100644
--- a/pkgs/by-name/hy/hydroxide/package.nix
+++ b/pkgs/by-name/hy/hydroxide/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromCodeberg,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
@@ -11,8 +12,8 @@ buildGoModule (finalAttrs: {
   src = fetchFromCodeberg {
     owner = "emersion";
     repo = "hydroxide";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-HwnF2Q1380GldXAKMupfqC8y+rlW109cy9dQPJBFPGc=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HwnF2Q1380GldXAKMupfqC8y+rlW109cy9dQPJBFPGc=";
   };
 
   vendorHash = "sha256-wLkdLcaXuE/LdoF6V2STB1Mv4nfmgIwXVH7bmOvUWNY=";
@@ -21,10 +22,13 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "cmd/hydroxide" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Third-party, open-source ProtonMail bridge";
     homepage = "https://codeberg.org/emersion/hydroxide";
     license = lib.licenses.mit;
     mainProgram = "hydroxide";
+    maintainers = with lib.maintainers; [ kamadorueda ];
   };
 })
