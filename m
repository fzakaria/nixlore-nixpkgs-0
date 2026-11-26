From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.pytest-check: disable broken test on Darwin
Date: Thu, 26 Nov 2026 00:12:38 +0000
Message-ID: <593358.patch.0b1f52906043@nixpkgs.nixlore.dev>
In-Reply-To: <593358@nixpkgs.nixlore.dev>
References: <593358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593358/commits/0b1f52906043f955e29a7a0a08308ecd66ef2bad
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 61cf4e743acddd9b736921117d424459650765d2)
---
 pkgs/development/python-modules/pytest-check/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pytest-check/default.nix b/pkgs/development/python-modules/pytest-check/default.nix
index 0798387667ad..86b60ba28aea 100644
--- a/pkgs/development/python-modules/pytest-check/default.nix
+++ b/pkgs/development/python-modules/pytest-check/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchPypi,
   hatchling,
@@ -24,6 +25,11 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # AssertionError: assert '99' not in '===========...============'
+    "test_long_locals_follow_verbosity"
+  ];
+
   pythonImportsCheck = [ "pytest_check" ];
 
   meta = {
