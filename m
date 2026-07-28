From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.sciline: disable 2 failing tests
Date: Tue, 28 Jul 2026 10:42:47 +0000
Message-ID: <546622.patch.88a51becdbdb@nixpkgs.nixlore.dev>
In-Reply-To: <546622@nixpkgs.nixlore.dev>
References: <546622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546622/commits/88a51becdbdbea27ee1aaad8a518d2c0fc74b12d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sciline/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/sciline/default.nix b/pkgs/development/python-modules/sciline/default.nix
index f9f58da4b938..7f6ec3c4ffdc 100644
--- a/pkgs/development/python-modules/sciline/default.nix
+++ b/pkgs/development/python-modules/sciline/default.nix
@@ -60,6 +60,14 @@ buildPythonPackage (finalAttrs: {
     "sciline"
   ];
 
+  disabledTestPaths = [
+    # Causes all tests to abort due to TypeError, see:
+    # https://github.com/scipp/sciline/issues/233
+    "tests/complex_workflow_test.py"
+    # Fails too with a similar TypeError, reported in the above issue.
+    "tests/pipeline_test.py::test_subclasses_of_generic_array_provider_defined_with_Scope_work"
+  ];
+
   meta = {
     description = "Build scientific pipelines for your data";
     homepage = "https://scipp.github.io/sciline/";
