From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.extras: enable tests
Date: Mon, 20 Jul 2026 23:13:57 +0000
Message-ID: <544006.patch.9d499eb9c263@nixpkgs.nixlore.dev>
In-Reply-To: <544006@nixpkgs.nixlore.dev>
References: <544006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544006/commits/9d499eb9c263d7083fe46cc271c8d6b6cac28266
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/extras/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/extras/default.nix b/pkgs/development/python-modules/extras/default.nix
index eea0fcc57049..a7fd5bbdb958 100644
--- a/pkgs/development/python-modules/extras/default.nix
+++ b/pkgs/development/python-modules/extras/default.nix
@@ -3,6 +3,8 @@
   buildPythonPackage,
   fetchPypi,
   setuptools,
+  pytestCheckHook,
+  testtools,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -17,8 +19,15 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
-  # error: invalid command 'test'
-  doCheck = false;
+  preCheck = ''
+    substituteInPlace extras/tests/test_extras.py \
+        --replace-fail "assertEquals(" "assertEqual("
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    testtools
+  ];
 
   meta = {
     description = "Useful extra bits for Python - things that should be in the standard library";
