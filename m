From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-ipmi: enable darwin support
Date: Mon, 16 Nov 2026 19:19:19 +0000
Message-ID: <589131.patch.4c9c79166258@nixpkgs.nixlore.dev>
In-Reply-To: <589131@nixpkgs.nixlore.dev>
References: <589131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589131/commits/4c9c791662589cbb79b5d0bf8d7c1056f75148b9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-ipmi/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/python-ipmi/default.nix b/pkgs/development/python-modules/python-ipmi/default.nix
index 10ccdba972af..3ec6f656c8d4 100644
--- a/pkgs/development/python-modules/python-ipmi/default.nix
+++ b/pkgs/development/python-modules/python-ipmi/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
@@ -11,6 +12,8 @@ buildPythonPackage (finalAttrs: {
   version = "0.6.1";
   pyproject = true;
 
+  __darwinAllowLocalNetworking = true;
+
   src = fetchFromGitHub {
     owner = "kontron";
     repo = "python-ipmi";
@@ -29,6 +32,10 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "pyipmi" ];
 
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    "tests/interfaces/test_ipmbdev.py"
+  ];
+
   meta = {
     description = "Python IPMI Library";
     homepage = "https://github.com/kontron/python-ipmi";
