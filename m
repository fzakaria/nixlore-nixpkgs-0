From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] angle: Correct pre/postInstall phase hooks
Date: Mon, 22 Sep 2025 20:44:48 +0000
Message-ID: <445328.patch.8157f6caa4e5@nixpkgs.nixlore.dev>
In-Reply-To: <445328@nixpkgs.nixlore.dev>
References: <445328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445328/commits/8157f6caa4e52352f64f9dbabc431eb3e4c299f2
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/angle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/angle/package.nix b/pkgs/by-name/an/angle/package.nix
index aa26d67bd2e9..93a02c006fd7 100644
--- a/pkgs/by-name/an/angle/package.nix
+++ b/pkgs/by-name/an/angle/package.nix
@@ -129,7 +129,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   installPhase = ''
-    runHook preInstallPhase
+    runHook preInstall
 
     install -v -m755 -D \
       *${stdenv.hostPlatform.extensions.sharedLibrary}* \
@@ -169,7 +169,7 @@ stdenv.mkDerivation (finalAttrs: {
     Cflags: -I''${includedir}
     EOF
 
-    runHook postInstallPhase
+    runHook postInstall
   '';
 
   meta = {
