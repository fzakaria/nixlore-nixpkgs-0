From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xpra: 6.5.4 -> 6.5.5
Date: Fri, 16 Oct 2026 05:47:46 +0000
Message-ID: <574712.patch.4ecea581a8dc@nixpkgs.nixlore.dev>
In-Reply-To: <574712@nixpkgs.nixlore.dev>
References: <574712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574712/commits/4ecea581a8dc3bf0c9aa889c413eccbb2bc20e3f
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xpra/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
index 70c6c5986b38..df55a20e8d31 100644
--- a/pkgs/by-name/xp/xpra/package.nix
+++ b/pkgs/by-name/xp/xpra/package.nix
@@ -102,16 +102,16 @@ let
     stdenv = if withNvenc then cudaPackages.backendStdenv else stdenv;
   };
 in
-effectiveBuildPythonApplication rec {
+effectiveBuildPythonApplication (finalAttrs: {
   pname = "xpra";
-  version = "6.5.4";
+  version = "6.5.5";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "Xpra-org";
     repo = "xpra";
-    tag = "v${version}";
-    hash = "sha256-TXqnheJjq3WZZffbEPjS5/u/02OlJkDJ9IqyCabYr1E=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/QtrpTcVPCUzcPPTR5YXD9jhcZ2Qg6XZ1K3RGQ2XmVo=";
   };
 
   patches = [
@@ -296,7 +296,7 @@ effectiveBuildPythonApplication rec {
   meta = {
     homepage = "https://github.com/Xpra-org/xpra";
     description = "Persistent remote applications for X";
-    changelog = "https://github.com/Xpra-org/xpra/releases/tag/v${version}";
+    changelog = "https://github.com/Xpra-org/xpra/releases/tag/v${finalAttrs.version}";
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [
@@ -304,4 +304,4 @@ effectiveBuildPythonApplication rec {
       mvnetbiz
     ];
   };
-}
+})
