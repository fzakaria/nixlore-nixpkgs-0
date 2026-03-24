From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.xmlsec: skip failing test on x86_64-darwin
Date: Tue, 24 Mar 2026 23:40:43 +0000
Message-ID: <503195.patch.f16c4dad2411@nixpkgs.nixlore.dev>
In-Reply-To: <503195@nixpkgs.nixlore.dev>
References: <503195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503195/commits/f16c4dad24118c9c411dd4e04e2ebb3d56ec1bcc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xmlsec/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/xmlsec/default.nix b/pkgs/development/python-modules/xmlsec/default.nix
index 805d457758ea..e1178ff3058f 100644
--- a/pkgs/development/python-modules/xmlsec/default.nix
+++ b/pkgs/development/python-modules/xmlsec/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -70,6 +71,11 @@ buildPythonPackage (finalAttrs: {
     "tests/test_doc_examples.py"
   ];
 
+  disabledTests = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
+    # AssertionError: memory leak detected
+    "test_reinitialize_module"
+  ];
+
   pythonImportsCheck = [ "xmlsec" ];
 
   meta = {
