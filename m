From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pysim: 0.3-unstable-2023-08-13 -> 1.0-unstable-2025-09-04
Date: Mon, 22 Sep 2025 12:56:11 +0000
Message-ID: <445219.patch.82e228f89c1e@nixpkgs.nixlore.dev>
In-Reply-To: <445219@nixpkgs.nixlore.dev>
References: <445219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445219/commits/82e228f89c1e1edddfc6d57d3fdeeb9a0242345d
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysim/default.nix          | 49 ++++++++++++-------
 1 file changed, 32 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/pysim/default.nix b/pkgs/development/python-modules/pysim/default.nix
index 99563f726096..7d8d8f3d9716 100644
--- a/pkgs/development/python-modules/pysim/default.nix
+++ b/pkgs/development/python-modules/pysim/default.nix
@@ -2,56 +2,67 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  nix-update-script,
+
   setuptools,
   pytestCheckHook,
+
+  asn1tools,
+  bidict,
+  cmd2,
   colorlog,
-  smpp-pdu,
-  pyscard,
-  packaging,
+  construct,
+  cryptography,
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
   pyserial,
   pytlv,
-  cmd2,
+  pyyaml,
+  smpp-pdu,
+  smpp-twisted3,
+  termcolor,
 }:
 
 buildPythonPackage {
   pname = "pysim";
-  version = "unstable-2023-08-13";
+  version = "1.0-unstable-2025-09-04";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "osmocom";
     repo = "pysim";
-    rev = "09ff0e2b433b7143d5b40b4494744569b805e554";
-    hash = "sha256-7IwIovGR0GcS1bidSqoytmombK6NkLSVAfKB2teW2JU=";
+    rev = "92841f2cd5f65aec0dfa3ad7a7643605c54abf3a";
+    hash = "sha256-gXnc8QsHsF5XQO14fOszBnFeo5Mh/w5TNpY6zBTZdrk=";
   };
 
   postPatch = ''
-    substituteInPlace setup.py --replace 'smpp.pdu @ git+https://github.com/hologram-io/smpp.pdu' 'smpp.pdu'
+    substituteInPlace setup.py --replace-fail 'smpp.pdu @ git+https://github.com/hologram-io/smpp.pdu' 'smpp.pdu'
   '';
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
+    asn1tools
     bidict
     cmd2
     colorlog
     construct
+    cryptography
     gsm0338
     jsonpath-ng
     packaging
     pycryptodomex
+    pyosmocom
     pyscard
     pyserial
     pytlv
     pyyaml
     smpp-pdu
+    smpp-twisted3
     termcolor
   ];
 
@@ -59,10 +70,14 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "pySim" ];
 
-  meta = with lib; {
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
     description = "Python tool to program SIMs / USIMs / ISIMs";
     homepage = "https://github.com/osmocom/pysim";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ flokli ];
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ flokli ];
   };
 }
