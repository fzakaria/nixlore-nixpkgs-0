From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.doc8: fix build and tests
Date: Sat, 28 Feb 2026 14:05:32 +0000
Message-ID: <495211.patch.85629c5c8d8f@nixpkgs.nixlore.dev>
In-Reply-To: <495211@nixpkgs.nixlore.dev>
References: <495211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495211/commits/85629c5c8d8fcd8ac888c472c94421a80658a82e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/doc8/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/doc8/default.nix b/pkgs/development/python-modules/doc8/default.nix
index b0eb3ef93ea4..3ed87d5f5081 100644
--- a/pkgs/development/python-modules/doc8/default.nix
+++ b/pkgs/development/python-modules/doc8/default.nix
@@ -23,6 +23,8 @@ buildPythonPackage rec {
     hash = "sha256-EmetMnWJcfvPmRRCQXo5Nce8nlJVDnNiLg5WulXqHUA=";
   };
 
+  pythonRelaxDeps = [ "docutils" ];
+
   build-system = [
     setuptools-scm
     wheel
@@ -40,6 +42,10 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  pytestFlags = [
+    "-Wignore::PendingDeprecationWarning"
+  ];
+
   pythonImportsCheck = [ "doc8" ];
 
   meta = {
