From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xnlinkfinder: 6.0 -> 8.2
Date: Tue, 28 Apr 2026 20:55:55 +0000
Message-ID: <514548.patch.be57faccf28f@nixpkgs.nixlore.dev>
In-Reply-To: <514548@nixpkgs.nixlore.dev>
References: <514548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514548/commits/be57faccf28fef1b0e2f4a7cd3a255dc05fb89be
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/xnl-h4ck3r/xnLinkFinder/blob/v8.2/CHANGELOG.md
---
 pkgs/by-name/xn/xnlinkfinder/package.nix | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/xn/xnlinkfinder/package.nix b/pkgs/by-name/xn/xnlinkfinder/package.nix
index e2e2bcdc7d45..2ea04ee16a96 100644
--- a/pkgs/by-name/xn/xnlinkfinder/package.nix
+++ b/pkgs/by-name/xn/xnlinkfinder/package.nix
@@ -1,41 +1,43 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch,
   python3,
+  writableTmpDirAsHomeHook,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "xnlinkfinder";
-  version = "6.0";
+  version = "8.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "xnl-h4ck3r";
     repo = "xnLinkFinder";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UMHMWHLJOhEeR+vO4YE3aNzdsvMAXPpQHQgdFf1QeMY=";
+    hash = "sha256-xym8ruHPAseqmWLUtCPTlpr3REDrpbWor66aNvfASjA=";
   };
 
-  patches = [
-    # Clean-up setup.py
-    (fetchpatch {
-      name = "clean-up.patch";
-      url = "https://github.com/xnl-h4ck3r/xnLinkFinder/commit/8ef5e2ecf4c627b389cb7bb526f10fffe84acc13.patch";
-      hash = "sha256-14j3dFgehhPdqAe4e9FsB8sD66hKnNaPmDJRV1mQTDo=";
-    })
+  pythonRemoveDeps = [
+    # python already provides urllib.parse
+    "urlparse3"
   ];
 
   build-system = with python3.pkgs; [ setuptools ];
 
+  nativeBuildInputs = [ writableTmpDirAsHomeHook ];
+
   dependencies = with python3.pkgs; [
     beautifulsoup4
     html5lib
+    inflect
     lxml
+    playwright
     psutil
+    pypdf
     pyyaml
     requests
     termcolor
+    tldextract
     urllib3
   ];
 
@@ -47,7 +49,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   meta = {
     description = "Tool to discover endpoints, potential parameters, and a target specific wordlist for a given target";
     homepage = "https://github.com/xnl-h4ck3r/xnLinkFinder";
-    changelog = "https://github.com/xnl-h4ck3r/xnLinkFinder/blob/${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/xnl-h4ck3r/xnLinkFinder/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "xnLinkFinder";
