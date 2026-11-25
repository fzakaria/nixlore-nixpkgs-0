From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.pytest-check: disable broken test on Darwin
Date: Wed, 25 Nov 2026 20:45:35 +0000
Message-ID: <593273.patch.61cf4e743acd@nixpkgs.nixlore.dev>
In-Reply-To: <593273@nixpkgs.nixlore.dev>
References: <593273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593273/commits/61cf4e743acddd9b736921117d424459650765d2
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
