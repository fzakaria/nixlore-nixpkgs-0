From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dynamips: add versionCheckHook, enable strictDeps and __structuredAttrs
Date: Tue, 03 Nov 2026 12:25:35 +0000
Message-ID: <582664.patch.991a8ea0050f@nixpkgs.nixlore.dev>
In-Reply-To: <582664@nixpkgs.nixlore.dev>
References: <582664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582664/commits/991a8ea0050f5d20d37f2f9a556593fffd63c210
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dy/dynamips/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dy/dynamips/package.nix b/pkgs/by-name/dy/dynamips/package.nix
index b87e320ff400..da8f6ed5137a 100644
--- a/pkgs/by-name/dy/dynamips/package.nix
+++ b/pkgs/by-name/dy/dynamips/package.nix
@@ -7,12 +7,16 @@
   libpcap,
   nix-update-script,
   pkg-config,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dynamips";
   version = "0.2.25";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "GNS3";
     repo = "dynamips";
@@ -34,6 +38,9 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "DYNAMIPS_CODE" "stable")
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru = {
     updateScript = nix-update-script { };
   };
@@ -45,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
       routers.
     '';
     homepage = "https://github.com/GNS3/dynamips";
-    changelog = "https://github.com/GNS3/dynamips/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/GNS3/dynamips/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Plus;
     mainProgram = "dynamips";
     maintainers = with lib.maintainers; [
