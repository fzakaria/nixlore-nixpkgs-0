From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spacy: 3.8.14 -> 3.8.16
Date: Sun, 30 Aug 2026 08:07:32 +0000
Message-ID: <557925.patch.d89f5d5c39ef@nixpkgs.nixlore.dev>
In-Reply-To: <557925@nixpkgs.nixlore.dev>
References: <557925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557925/commits/d89f5d5c39ef90b43236a4433f8d602e2735d4d8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/explosion/spaCy/compare/release-v3.8.14...release-v3.8.16

Changelog: https://github.com/explosion/spaCy/releases/tag/release-v3.8.16
---
 pkgs/development/python-modules/spacy/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
index 1847d106c909..1ca139878dae 100644
--- a/pkgs/development/python-modules/spacy/default.nix
+++ b/pkgs/development/python-modules/spacy/default.nix
@@ -48,14 +48,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "spacy";
-  version = "3.8.14";
+  version = "3.8.16";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "explosion";
     repo = "spaCy";
     tag = "release-v${finalAttrs.version}";
-    hash = "sha256-w9cNP304H/EntpoMkXGwkxIVoThkl5HZPDK4+k4Py0Y=";
+    hash = "sha256-EFzzb9hMBjFh3hD+xId7uxkTVsg92WNiUaCKBRa0bnw=";
   };
 
   build-system = [
@@ -111,6 +112,9 @@ buildPythonPackage (finalAttrs: {
   disabledTestMarks = [ "slow" ];
 
   disabledTests = [
+    # ValueError: [E002] Can't find factory for 'assert_sents' for language English (en).
+    "test_annotating_components_from_config"
+
     # touches network
     "test_download_compatibility"
     "test_validate_compatibility_table"
