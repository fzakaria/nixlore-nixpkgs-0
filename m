From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pyhanko-cli: 0.2.0 -> 0.2.1
Date: Wed, 11 Feb 2026 08:55:54 +0000
Message-ID: <489358.patch.52c5f5a180d5@nixpkgs.nixlore.dev>
In-Reply-To: <489358@nixpkgs.nixlore.dev>
References: <489358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489358/commits/52c5f5a180d539d1f6d5c6804fd0bd690b77108b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/MatthiasValvekens/pyhanko/compare/pyhanko-cli/v0.2.0...pyhanko-cli/v0.2.1

Changelog: https://github.com/MatthiasValvekens/pyHanko/blob/pyhanko-cli/pyhanko-cli/v0.2.1/docs/changelog.rst#pyhanko-cli
---
 pkgs/by-name/py/pyhanko-cli/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/py/pyhanko-cli/package.nix b/pkgs/by-name/py/pyhanko-cli/package.nix
index db211fb50a52..b39dd5350d33 100644
--- a/pkgs/by-name/py/pyhanko-cli/package.nix
+++ b/pkgs/by-name/py/pyhanko-cli/package.nix
@@ -2,18 +2,19 @@
   lib,
   fetchFromGitHub,
   python3Packages,
+  versionCheckHook,
   nix-update-script,
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pyhanko-cli";
-  version = "0.2.0";
+  version = "0.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MatthiasValvekens";
     repo = "pyhanko";
     tag = "pyhanko-cli/v${finalAttrs.version}";
-    hash = "sha256-ZDHAcI2yoiVifYt05V85lz8mJmoyi10g4XoLQ+LhLHE=";
+    hash = "sha256-UyJ9odchy63CcCkJVtBgraRQuD2fxqCciwLuhN4+8aw=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/pkgs/pyhanko-cli";
@@ -40,13 +41,21 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ]
     ++ lib.concatAttrValues pyhanko.optional-dependencies;
 
-  nativeCheckInputs = with python3Packages; [
+  nativeCheckInputs = [
+    versionCheckHook
+  ]
+  ++ (with python3Packages; [
     pytestCheckHook
     pyhanko.testData
     requests-mock
     freezegun
     certomancer
     aiohttp
+  ]);
+
+  disabledTestPaths = [
+    # ImportError: cannot import name 'SOFTHSM' from 'test_utils.signing_commons'
+    "tests/test_cli_signing_pkcs11.py"
   ];
 
   passthru.updateScript = nix-update-script {
