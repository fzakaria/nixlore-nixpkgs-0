From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.icalendar: 7.2.0 -> 7.2.2
Date: Fri, 24 Jul 2026 04:51:35 +0000
Message-ID: <545121.patch.d71711a1cb5e@nixpkgs.nixlore.dev>
In-Reply-To: <545121@nixpkgs.nixlore.dev>
References: <545121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545121/commits/d71711a1cb5e26edb73a6979f21df837c6e08776
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/collective/icalendar/blob/v7.2.2/CHANGES.rst
https://github.com/collective/icalendar/security/advisories/GHSA-qjcq-q7h7-r74v

Fixes: GHSA-qjcq-q7h7-r74v
---
 .../python-modules/icalendar/default.nix            | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/icalendar/default.nix b/pkgs/development/python-modules/icalendar/default.nix
index 09d7eedadbad..0b4b86cb32ba 100644
--- a/pkgs/development/python-modules/icalendar/default.nix
+++ b/pkgs/development/python-modules/icalendar/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  replaceVars,
   pythonOlder,
   hatch-vcs,
   hatchling,
@@ -14,16 +13,16 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
-  version = "7.2.0";
+buildPythonPackage (finalAttrs: {
+  version = "7.2.2";
   pname = "icalendar";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "collective";
     repo = "icalendar";
-    tag = "v${version}";
-    hash = "sha256-0NKNbWigZ3BOfKBM8Q+XrOdoFBOF5Lu4XujJcYCMuMw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QDxyMotlG50khBP9luRwoXa9YyZ5qOA/vbdHMwFXv3g=";
   };
 
   nativeBuildInputs = [
@@ -58,11 +57,11 @@ buildPythonPackage rec {
   enabledTestPaths = [ "src/icalendar" ];
 
   meta = {
-    changelog = "https://github.com/collective/icalendar/blob/${src.tag}/CHANGES.rst";
+    changelog = "https://github.com/collective/icalendar/blob/${finalAttrs.src.tag}/CHANGES.rst";
     description = "Parser/generator of iCalendar files";
     mainProgram = "icalendar";
     homepage = "https://github.com/collective/icalendar";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ olcai ];
   };
-}
+})
