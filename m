From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mammoth: migrate to finalAttrs
Date: Sun, 27 Sep 2026 15:26:49 +0000
Message-ID: <567537.patch.47f2c00b0e1f@nixpkgs.nixlore.dev>
In-Reply-To: <567537@nixpkgs.nixlore.dev>
References: <567537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567537/commits/47f2c00b0e1f88397101f11394057a9cab8ce1c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mammoth/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/mammoth/default.nix b/pkgs/development/python-modules/mammoth/default.nix
index ed2fdd0d6ee0..98d709417f49 100644
--- a/pkgs/development/python-modules/mammoth/default.nix
+++ b/pkgs/development/python-modules/mammoth/default.nix
@@ -11,7 +11,7 @@
   gitUpdater,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mammoth";
   version = "1.13.0";
   pyproject = true;
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "mwilliamson";
     repo = "python-mammoth";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-F8lgtxlvM44qvHTv5wK6CKGepV6Jh+SWUoWEzdnLkEI=";
   };
 
@@ -32,8 +32,6 @@ buildPythonPackage rec {
 
   dependencies = [ cobble ];
 
-  pythonImportsCheck = [ "mammoth" ];
-
   nativeCheckInputs = [
     funk
     pytestCheckHook
@@ -45,13 +43,15 @@ buildPythonPackage rec {
     export PATH=$out/bin:$PATH
   '';
 
+  pythonImportsCheck = [ "mammoth" ];
+
   passthru.updateScript = gitUpdater { };
 
   meta = {
     description = "Convert Word documents (.docx files) to HTML";
     homepage = "https://github.com/mwilliamson/python-mammoth";
-    changelog = "https://github.com/mwilliamson/python-mammoth/blob/${src.tag}/NEWS";
+    changelog = "https://github.com/mwilliamson/python-mammoth/blob/${finalAttrs.src.tag}/NEWS";
     license = lib.licenses.bsd2;
     maintainers = [ ];
   };
-}
+})
