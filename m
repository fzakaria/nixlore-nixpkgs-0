From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] imapsync: cleanup
Date: Tue, 16 Dec 2025 06:47:25 +0000
Message-ID: <471264.patch.595b1ca35574@nixpkgs.nixlore.dev>
In-Reply-To: <471264@nixpkgs.nixlore.dev>
References: <471264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471264/commits/595b1ca3557430487ea694cb5efbbe2ded2e34c6
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imapsync/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/im/imapsync/package.nix b/pkgs/by-name/im/imapsync/package.nix
index 6c0a5c452f3d..43ccee9bac56 100644
--- a/pkgs/by-name/im/imapsync/package.nix
+++ b/pkgs/by-name/im/imapsync/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     sed -i -e s@/usr@$out@ Makefile
-    substituteInPlace INSTALL.d/prerequisites_imapsync --replace "PAR::Packer" ""
+    substituteInPlace INSTALL.d/prerequisites_imapsync --replace-fail "PAR::Packer" ""
   '';
 
   postInstall = ''
@@ -68,13 +68,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Mail folder synchronizer between IMAP servers";
-    mainProgram = "imapsync";
-    homepage = "https://imapsync.lamiral.info/";
+    homepage = "https://imapsync.lamiral.info";
     license = lib.licenses.nlpl;
     maintainers = with lib.maintainers; [
       pSub
       motiejus
     ];
     platforms = lib.platforms.unix;
+    mainProgram = "imapsync";
   };
 })
