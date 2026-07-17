From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fmd-server: use pnpm_11, fix fetchPnpmDeps pnpm locking, adopt
Date: Fri, 17 Jul 2026 20:01:23 +0000
Message-ID: <543040.patch.21057e59ed39@nixpkgs.nixlore.dev>
In-Reply-To: <543040@nixpkgs.nixlore.dev>
References: <543040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543040/commits/21057e59ed39c6eabb6237f3d1d9b50f58387dd7
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fm/fmd-server/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fm/fmd-server/package.nix b/pkgs/by-name/fm/fmd-server/package.nix
index 5ed9b08dc0ab..4739be725067 100644
--- a/pkgs/by-name/fm/fmd-server/package.nix
+++ b/pkgs/by-name/fm/fmd-server/package.nix
@@ -5,7 +5,7 @@
   fetchPnpmDeps,
   nix-update-script,
   nodejs,
-  pnpm_10,
+  pnpm_11,
   pnpmConfigHook,
   stdenv,
   versionCheckHook,
@@ -27,10 +27,10 @@ buildGoModule (
 
     pnpmDeps = fetchPnpmDeps {
       inherit (ui) pname src;
-      inherit pnpm_10;
+      pnpm = pnpm_11;
       sourceRoot = "${finalAttrs.src.name}/${ui.pnpmRoot}";
-      fetcherVersion = 3;
-      hash = "sha256-vKSKPwOkb7TwDUlkl8lUvO6tLKp2NyBQ0BGxThUN2P8=";
+      fetcherVersion = 4;
+      hash = "sha256-RdCB43NIu+LmVti3g+gBTAGeYgCtVXr6q3lCh5UCdMg=";
     };
 
     vendorHash = "sha256-cFIg9mOSQbrYHW4kg4aTeTaF+gy1jNpAlg8qepb81Jc=";
@@ -55,7 +55,7 @@ buildGoModule (
       nativeBuildInputs = [
         nodejs
         pnpmConfigHook
-        pnpm_10
+        pnpm_11
       ];
 
       buildPhase = ''
@@ -86,6 +86,7 @@ buildGoModule (
       maintainers = with lib.maintainers; [
         j0hax
         jthulhu
+        kybe236
       ];
       teams = [ lib.teams.ngi ];
       mainProgram = "fmd-server";
