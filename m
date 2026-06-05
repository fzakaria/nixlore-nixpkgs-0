From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.pyacoustid: 1.3.0 -> 1.3.1, cleanup, modernise
Date: Fri, 05 Jun 2026 15:57:18 +0000
Message-ID: <528483.patch.6b6c73f946ca@nixpkgs.nixlore.dev>
In-Reply-To: <528483@nixpkgs.nixlore.dev>
References: <528483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528483/commits/6b6c73f946caace6e7c61e6f17a2028ffdf40b96
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyacoustid/default.nix     | 53 +++++++++++--------
 1 file changed, 31 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/pyacoustid/default.nix b/pkgs/development/python-modules/pyacoustid/default.nix
index 80a06edc804e..aa9455e70c2b 100644
--- a/pkgs/development/python-modules/pyacoustid/default.nix
+++ b/pkgs/development/python-modules/pyacoustid/default.nix
@@ -1,42 +1,51 @@
 {
   lib,
-  buildPythonPackage,
-  fetchPypi,
-  requests,
   audioread,
+  buildPythonPackage,
+  fetchFromGitHub,
   pkgs,
+  poetry-core,
+  pytestCheckHook,
+  requests,
+  stdenv,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyacoustid";
-  version = "1.3.0";
-  format = "setuptools";
+  version = "1.3.1";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-X09IcZHBnruQgnCxt7UpfxMtozKxVouWqRRXTAee0Xc=";
+  src = fetchFromGitHub {
+    owner = "beetbox";
+    repo = "pyacoustid";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7bL1g7Zvzc+Re0zSjsEqFsNzgkgwh+onoS4sQk0t55o=";
   };
 
-  propagatedBuildInputs = [
-    requests
-    audioread
-  ];
-
   postPatch = ''
-    sed -i \
-        -e '/^FPCALC_COMMAND *=/s|=.*|= "${pkgs.chromaprint}/bin/fpcalc"|' \
-        acoustid.py
+    substituteInPlace chromaprint.py \
+      --replace "ctypes.CDLL(name" 'ctypes.CDLL("${lib.getLib pkgs.chromaprint}/lib/libchromaprint${stdenv.hostPlatform.extensions.sharedLibrary}"'
   '';
 
-  # package has no tests
-  doCheck = false;
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    audioread
+    requests
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "acoustid" ];
 
   meta = {
-    description = "Bindings for Chromaprint acoustic fingerprinting";
-    homepage = "https://github.com/sampsyo/pyacoustid";
+    description = "Bindings for Chromaprint acoustic fingerprinting and the Acoustid Web service";
+    homepage = "https://github.com/beetbox/pyacoustid";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
