From: "sotormd" <sotormd@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minisign: modernize, add sotormd as maintainer
Date: Sun, 13 Sep 2026 14:11:36 +0000
Message-ID: <562896.patch.255991f7ab57@nixpkgs.nixlore.dev>
In-Reply-To: <562896@nixpkgs.nixlore.dev>
References: <562896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562896/commits/255991f7ab574e815cd671890ca5c5e9504149e0
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minisign/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/minisign/package.nix b/pkgs/by-name/mi/minisign/package.nix
index 0c500c447769..cdd774c7f589 100644
--- a/pkgs/by-name/mi/minisign/package.nix
+++ b/pkgs/by-name/mi/minisign/package.nix
@@ -5,6 +5,7 @@
   cmake,
   pkg-config,
   libsodium,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -14,8 +15,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     repo = "minisign";
     owner = "jedisct1";
-    rev = finalAttrs.version;
-    sha256 = "sha256-qhAzhht9p4bsa2ntJwhcNurm8QgYYiKi3dA3ifpT8aw=";
+    tag = finalAttrs.version;
+    hash = "sha256-qhAzhht9p4bsa2ntJwhcNurm8QgYYiKi3dA3ifpT8aw=";
   };
 
   nativeBuildInputs = [
@@ -24,6 +25,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [ libsodium ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Simple tool for signing files and verifying signatures";
     longDescription = ''
@@ -33,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://jedisct1.github.io/minisign/";
     license = lib.licenses.isc;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ sotormd ];
     platforms = lib.platforms.unix;
     mainProgram = "minisign";
   };
