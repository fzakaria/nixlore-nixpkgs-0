From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] python3Packages.crypto{datahub,lyzer,parser}: 1.5.0 -> 1.6.1
Date: Thu, 05 Nov 2026 14:02:03 +0000
Message-ID: <583622.patch.d66ef7348540@nixpkgs.nixlore.dev>
In-Reply-To: <583622@nixpkgs.nixlore.dev>
References: <583622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583622/commits/d66ef73485406f69d5b124b3668bfc87276ad8d9
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
- https://gitlab.com/coroner/cryptodatahub/-/blob/v1.6.1/CHANGELOG.rst
- https://gitlab.com/coroner/cryptolyzer/-/blob/v1.6.1/CHANGELOG.rst
- https://gitlab.com/coroner/cryptoparser/-/blob/v1.6.1/CHANGELOG.rst

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 0aec4d24f92eb9f3dcb6b99035461a943c00cd03)
---
 .../python-modules/cryptodatahub/default.nix  |  6 +++--
 .../python-modules/cryptolyzer/default.nix    | 24 +++++++++----------
 .../python-modules/cryptoparser/default.nix   | 12 ++--------
 3 files changed, 17 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/python-modules/cryptodatahub/default.nix b/pkgs/development/python-modules/cryptodatahub/default.nix
index cd1870d2a227..cafff67ba90f 100644
--- a/pkgs/development/python-modules/cryptodatahub/default.nix
+++ b/pkgs/development/python-modules/cryptodatahub/default.nix
@@ -8,6 +8,7 @@
   pyfakefs,
   pytestCheckHook,
   python-dateutil,
+  pyyaml,
   setuptools,
   setuptools-scm,
   urllib3,
@@ -15,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cryptodatahub";
-  version = "1.5.0";
+  version = "1.6.1";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "coroner";
     repo = "cryptodatahub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iXM3LV/obJu3Rvl57ny7/BJINxK2b+qTgBCyu3BDris=";
+    hash = "sha256-iR+21qY1IxaGg9s9E82RbxSLMA+50ztDBXci1+iJPXY=";
   };
 
   build-system = [
@@ -41,6 +42,7 @@ buildPythonPackage (finalAttrs: {
     beautifulsoup4
     pyfakefs
     pytestCheckHook
+    pyyaml
   ];
 
   pythonImportsCheck = [ "cryptodatahub" ];
diff --git a/pkgs/development/python-modules/cryptolyzer/default.nix b/pkgs/development/python-modules/cryptolyzer/default.nix
index 4a8c0a5ef743..7edc469bad10 100644
--- a/pkgs/development/python-modules/cryptolyzer/default.nix
+++ b/pkgs/development/python-modules/cryptolyzer/default.nix
@@ -1,17 +1,17 @@
 {
   lib,
+  asn1crypto,
   attrs,
   beautifulsoup4,
   buildPythonPackage,
   certvalidator,
   colorama,
+  cryptodatahub,
   cryptoparser,
   dnspython,
   fetchFromGitLab,
-  pathlib2,
-  pyfakefs,
-  python-dateutil,
-  pycryptodome,
+  oscrypto,
+  pycryptodomex,
   requests,
   setuptools,
   setuptools-scm,
@@ -20,34 +20,32 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cryptolyzer";
-  version = "1.5.0";
+  version = "1.6.1";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "coroner";
     repo = "cryptolyzer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2U+7y88m+r1LzOiDp4QydnlQCjBfN6p56Yh9mZMjnyE=";
+    hash = "sha256-wGPxK6yL2g7EPb1hyfenm3Op3xJIpJsaWQJcTXx6O/o=";
   };
 
-  pythonRemoveDeps = [ "bs4" ];
-
   build-system = [
     setuptools
     setuptools-scm
   ];
 
   dependencies = [
+    asn1crypto
     attrs
     beautifulsoup4
     certvalidator
     colorama
+    cryptodatahub
     cryptoparser
     dnspython
-    pathlib2
-    pyfakefs
-    python-dateutil
-    pycryptodome
+    oscrypto
+    pycryptodomex
     requests
     urllib3
   ];
@@ -70,7 +68,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Cryptographic protocol analyzer";
     homepage = "https://gitlab.com/coroner/cryptolyzer";
-    changelog = "https://gitlab.com/coroner/cryptolyzer/-/blob/v${finalAttrs.version}/CHANGELOG.rst";
+    changelog = "https://gitlab.com/coroner/cryptolyzer/-/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     license = lib.licenses.mpl20;
     mainProgram = "cryptolyze";
     teams = with lib.teams; [ ngi ];
diff --git a/pkgs/development/python-modules/cryptoparser/default.nix b/pkgs/development/python-modules/cryptoparser/default.nix
index 10c1a12d6db8..21ce354027e5 100644
--- a/pkgs/development/python-modules/cryptoparser/default.nix
+++ b/pkgs/development/python-modules/cryptoparser/default.nix
@@ -5,7 +5,6 @@
   buildPythonPackage,
   cryptodatahub,
   fetchFromGitLab,
-  fetchpatch2,
   pyfakefs,
   setuptools,
   setuptools-scm,
@@ -15,23 +14,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cryptoparser";
-  version = "1.5.0";
+  version = "1.6.1";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "coroner";
     repo = "cryptoparser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HlsjenwXFDOA1uK+sn1oDHWxbzxIDriWS6pcZycEsis=";
+    hash = "sha256-V2h2lQjdDorqffLyo3RV3r0G/1wAYj2sa7LfKC25wjY=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      url = "https://gitlab.com/coroner/cryptoparser/-/merge_requests/2.diff";
-      hash = "sha256-T8dK6OMR41XUMrZ6B7ZybEtljZJOR2QbCiZl04dT3wA=";
-    })
-  ];
-
   build-system = [
     setuptools
     setuptools-scm
