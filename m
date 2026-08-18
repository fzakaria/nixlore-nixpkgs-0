From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.{cryptodatahub,cryptolyzer,cryptoparser}: 1.2.1 -> 1.5.0
Date: Tue, 18 Aug 2026 18:59:27 +0000
Message-ID: <554022.patch.166c4080991f@nixpkgs.nixlore.dev>
In-Reply-To: <554022@nixpkgs.nixlore.dev>
References: <554022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554022/commits/166c4080991ffad93a9c3ce9d9d86a0e3f3f8efd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
- https://gitlab.com/coroner/cryptodatahub/-/blob/v1.5.0/CHANGELOG.rst
- https://gitlab.com/coroner/cryptolyzer/-/blob/v1.5.0/CHANGELOG.rst
- https://gitlab.com/coroner/cryptoparser/-/blob/v1.5.0/CHANGELOG.rst

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 005d36e6208384e8028a47b10a2d2b9e9d8b3fb5)
---
 .../python-modules/cryptodatahub/default.nix  |  4 +--
 .../python-modules/cryptolyzer/default.nix    | 11 +++-----
 .../cryptolyzer/fix-dirs-exclude.patch        | 27 -------------------
 .../python-modules/cryptoparser/default.nix   |  4 +--
 4 files changed, 8 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/development/python-modules/cryptolyzer/fix-dirs-exclude.patch

diff --git a/pkgs/development/python-modules/cryptodatahub/default.nix b/pkgs/development/python-modules/cryptodatahub/default.nix
index f1b83ac239f4..cf0d617e0abd 100644
--- a/pkgs/development/python-modules/cryptodatahub/default.nix
+++ b/pkgs/development/python-modules/cryptodatahub/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cryptodatahub";
-  version = "1.2.1";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "coroner";
     repo = "cryptodatahub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Zu8E3k6jHFK+IIHWOalmdv/mPGhT7JjgjFkGiLxA4iI=";
+    hash = "sha256-iXM3LV/obJu3Rvl57ny7/BJINxK2b+qTgBCyu3BDris=";
   };
 
   build-system = [
diff --git a/pkgs/development/python-modules/cryptolyzer/default.nix b/pkgs/development/python-modules/cryptolyzer/default.nix
index 3acb13a63ce1..bde1bef552d2 100644
--- a/pkgs/development/python-modules/cryptolyzer/default.nix
+++ b/pkgs/development/python-modules/cryptolyzer/default.nix
@@ -11,6 +11,7 @@
   pathlib2,
   pyfakefs,
   python-dateutil,
+  pycryptodome,
   requests,
   setuptools,
   setuptools-scm,
@@ -19,21 +20,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cryptolyzer";
-  version = "1.2.1";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "coroner";
     repo = "cryptolyzer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-v+himg/DOBlIRiWBIGkxiahT3JGp384Ed4cUCIq6TOw=";
+    hash = "sha256-2U+7y88m+r1LzOiDp4QydnlQCjBfN6p56Yh9mZMjnyE=";
   };
 
-  patches = [
-    # https://gitlab.com/coroner/cryptolyzer/-/merge_requests/4
-    ./fix-dirs-exclude.patch
-  ];
-
   pythonRemoveDeps = [ "bs4" ];
 
   build-system = [
@@ -51,6 +47,7 @@ buildPythonPackage (finalAttrs: {
     pathlib2
     pyfakefs
     python-dateutil
+    pycryptodome
     requests
     urllib3
   ];
diff --git a/pkgs/development/python-modules/cryptolyzer/fix-dirs-exclude.patch b/pkgs/development/python-modules/cryptolyzer/fix-dirs-exclude.patch
deleted file mode 100644
index 0455c892b993..000000000000
--- a/pkgs/development/python-modules/cryptolyzer/fix-dirs-exclude.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-From 5ba89bc0bcc23fc7e8cd3eefb2d78b5a63f4fc66 Mon Sep 17 00:00:00 2001
-From: Ivan Mincik <ivan.mincik@gmail.com>
-Date: Wed, 17 Sep 2025 14:44:15 +0200
-Subject: [PATCH] Fix directories exclude from package
-
-* correctly exclude submodules directory
-* also exclude docs directory
----
- pyproject.toml | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/pyproject.toml b/pyproject.toml
-index 96a0fa89..a26ee257 100644
---- a/pyproject.toml
-+++ b/pyproject.toml
-@@ -106,7 +106,7 @@ technical_name = 'cryptolyzer'
- license-files = ['LICENSE.txt']
- 
- [tool.setuptools.packages.find]
--exclude = ['submodules']
-+exclude = ['submodules*', 'docs']
- 
- [tool.tox]
- envlist = [
--- 
-GitLab
-
diff --git a/pkgs/development/python-modules/cryptoparser/default.nix b/pkgs/development/python-modules/cryptoparser/default.nix
index 232c5ada513f..84f5dfbed117 100644
--- a/pkgs/development/python-modules/cryptoparser/default.nix
+++ b/pkgs/development/python-modules/cryptoparser/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cryptoparser";
-  version = "1.2.1";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "coroner";
     repo = "cryptoparser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-thhpXfLH5yB3pMUKFrMUJ8+8IGchF813ApKUrN+UuZA=";
+    hash = "sha256-HlsjenwXFDOA1uK+sn1oDHWxbzxIDriWS6pcZycEsis=";
   };
 
   patches = [
