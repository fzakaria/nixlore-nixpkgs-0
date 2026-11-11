From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] arelle.tests.build-headless: init
Date: Wed, 11 Nov 2026 12:20:49 +0000
Message-ID: <586694.patch.a312ad79dede@nixpkgs.nixlore.dev>
In-Reply-To: <586694@nixpkgs.nixlore.dev>
References: <586694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586694/commits/a312ad79dedebe7b54f9e6952a2163a1fc465bf8
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make sure we still check this build configuration in CI.
---
 .../python-modules/arelle-release/default.nix            | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/arelle-release/default.nix b/pkgs/development/python-modules/arelle-release/default.nix
index c0c44ac14b14..67ac1f512916 100644
--- a/pkgs/development/python-modules/arelle-release/default.nix
+++ b/pkgs/development/python-modules/arelle-release/default.nix
@@ -48,6 +48,9 @@
   writableTmpDirAsHomeHook,
   pytestCheckHook,
   boto3,
+
+  # tests
+  arelle, # prefer finalAttrs where possible
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -156,6 +159,12 @@ buildPythonPackage (finalAttrs: {
     "tests/unit_tests/arelle/test_import.py"
   ];
 
+  passthru = {
+    tests = {
+      build-headless = arelle.override { gui = false; };
+    };
+  };
+
   meta = {
     description = "Open source XBRL platform";
     longDescription = ''
