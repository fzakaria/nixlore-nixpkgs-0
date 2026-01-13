From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.extract-msg: cleanup, fix
Date: Tue, 13 Jan 2026 02:41:11 +0000
Message-ID: <479552.patch.5546bcdd690d@nixpkgs.nixlore.dev>
In-Reply-To: <479552@nixpkgs.nixlore.dev>
References: <479552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479552/commits/5546bcdd690dc6ec384e9b4e848e8e1004db0a19
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0324234a6b5bd38496c0ca34f41447a3d71504c4)
---
 .../python-modules/extract-msg/default.nix    | 31 +++++++++++--------
 1 file changed, 18 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/extract-msg/default.nix b/pkgs/development/python-modules/extract-msg/default.nix
index 171ee9acbd11..633218c3621b 100644
--- a/pkgs/development/python-modules/extract-msg/default.nix
+++ b/pkgs/development/python-modules/extract-msg/default.nix
@@ -1,19 +1,25 @@
 {
   lib,
-  beautifulsoup4,
   buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  beautifulsoup4,
   compressed-rtf,
   ebcdic,
-  fetchFromGitHub,
   olefile,
-  pytestCheckHook,
   red-black-tree-mod,
   rtfde,
-  setuptools,
   tzlocal,
+
+  # tests
+  pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "extract-msg";
   version = "0.55.0";
   pyproject = true;
@@ -21,18 +27,17 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "TeamMsgExtractor";
     repo = "msg-extractor";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-n/v3ubgzWlWqLXZfy1O7+FvTJoLMtgL7DFPL39SZnfM=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   pythonRelaxDeps = [
     "beautifulsoup4"
-    "olefile"
-    "red-black-tree-mod"
   ];
-
-  build-system = [ setuptools ];
-
   dependencies = [
     beautifulsoup4
     compressed-rtf
@@ -52,8 +57,8 @@ buildPythonPackage rec {
   meta = {
     description = "Extracts emails and attachments saved in Microsoft Outlook's .msg files";
     homepage = "https://github.com/TeamMsgExtractor/msg-extractor";
-    changelog = "https://github.com/TeamMsgExtractor/msg-extractor/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/TeamMsgExtractor/msg-extractor/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
