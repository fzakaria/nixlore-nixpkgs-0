From: "Jannik" <jannik@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pythonPackages.pysim: unstable-2023-08-13 -> unstable-2026-10-09
Date: Mon, 26 Oct 2026 07:33:03 +0000
Message-ID: <579111.patch.a4f7678f4a8c@nixpkgs.nixlore.dev>
In-Reply-To: <579111@nixpkgs.nixlore.dev>
References: <579111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579111/commits/a4f7678f4a8c44b22d6dccdb6f3275f7f42702e1
X-GitHub-Login: jeyemwey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cmd2_4/default.nix         |  2 +
 .../python-modules/pysim/default.nix          | 56 ++++++++++++-------
 2 files changed, 39 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/cmd2_4/default.nix b/pkgs/development/python-modules/cmd2_4/default.nix
index c9db6f49a1eb..aaa38b88b3c5 100644
--- a/pkgs/development/python-modules/cmd2_4/default.nix
+++ b/pkgs/development/python-modules/cmd2_4/default.nix
@@ -37,6 +37,8 @@ buildPythonPackage (finalAttrs: {
     rich-argparse
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   doCheck = true;
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/pysim/default.nix b/pkgs/development/python-modules/pysim/default.nix
index 5107b190d760..a1340254029c 100644
--- a/pkgs/development/python-modules/pysim/default.nix
+++ b/pkgs/development/python-modules/pysim/default.nix
@@ -1,68 +1,86 @@
 {
   lib,
+  asn1tools,
+  bidict,
   buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  pytestCheckHook,
+  cmd2_3,
   colorlog,
-  smpp-pdu,
-  pyscard,
-  packaging,
+  construct,
+  cryptography,
+  fetchFromGitHub,
   gsm0338,
-  bidict,
   jsonpath-ng,
-  termcolor,
-  pyyaml,
+  packaging,
   pycryptodomex,
-  construct,
+  pyosmocom,
+  pyscard,
+  pyshark,
   pyserial,
+  pytestCheckHook,
   pytlv,
-  cmd2,
+  pyyaml,
+  setuptools,
+  smpp-pdu,
+  smpp-twisted3,
+  smpplib,
+  termcolor,
 }:
 
 buildPythonPackage {
   pname = "pysim";
-  version = "unstable-2023-08-13";
+  version = "1.0-unstable-2026-10-09";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "osmocom";
     repo = "pysim";
-    rev = "09ff0e2b433b7143d5b40b4494744569b805e554";
-    hash = "sha256-7IwIovGR0GcS1bidSqoytmombK6NkLSVAfKB2teW2JU=";
+    rev = "9aa8934da2415b161eb9726adad2ba7b4f35d1a7";
+    hash = "sha256-0bqryqhL0CEETVGJ/xgp9EgTV2or8jrN1Y+jFWBQE20";
   };
 
   postPatch = ''
-    substituteInPlace setup.py --replace 'smpp.pdu @ git+https://github.com/hologram-io/smpp.pdu' 'smpp.pdu'
+    substituteInPlace setup.py --replace-fail 'smpp.pdu @ git+https://github.com/hologram-io/smpp.pdu' 'smpp.pdu'
   '';
 
   nativeBuildInputs = [ setuptools ];
 
   propagatedBuildInputs = [
+    asn1tools
     bidict
-    cmd2
+    cmd2_3
     colorlog
     construct
+    cryptography
     gsm0338
     jsonpath-ng
     packaging
     pycryptodomex
+    pyosmocom
     pyscard
+    pyshark
     pyserial
     pytlv
     pyyaml
     smpp-pdu
+    smpp-twisted3
+    smpplib
     termcolor
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  pythonImportsCheck = [ "pySim" ];
+  pythonImportsCheck = [
+    "pySim"
+    "pySim.commands"
+    "pySim.filesystem"
+    "pySim.transport"
+    "pySim.utils"
+  ];
 
   meta = {
     description = "Python tool to program SIMs / USIMs / ISIMs";
     homepage = "https://github.com/osmocom/pysim";
-    license = lib.licenses.gpl2;
-    maintainers = [ ];
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ jeyemwey ];
   };
 }
