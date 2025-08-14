From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.napalm-hp-procurve: refactor
Date: Thu, 14 Aug 2025 07:07:48 +0000
Message-ID: <433580.patch.7cbd39714426@nixpkgs.nixlore.dev>
In-Reply-To: <433580@nixpkgs.nixlore.dev>
References: <433580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433580/commits/7cbd39714426fb4d6bc386121f5b029fd6c78d54
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/napalm/hp-procurve.nix     | 25 ++++++++++++++-----
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/napalm/hp-procurve.nix b/pkgs/development/python-modules/napalm/hp-procurve.nix
index a44fe0becfe3..cf0cfe0d4ffe 100644
--- a/pkgs/development/python-modules/napalm/hp-procurve.nix
+++ b/pkgs/development/python-modules/napalm/hp-procurve.nix
@@ -5,21 +5,24 @@
   napalm,
   netmiko,
   pip,
+  pytest-cov-stub,
   pytestCheckHook,
   pythonOlder,
+  setuptools,
+  standard-telnetlib,
 }:
 
 buildPythonPackage rec {
   pname = "napalm-hp-procurve";
   version = "0.7.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "napalm-automation-community";
     repo = "napalm-hp-procurve";
-    rev = "refs/tags/${version}";
+    tag = version;
     hash = "sha256-cO4kxI90krj1knzixRKWxa77OAaxjO8dLTy02VpkV9M=";
   };
 
@@ -27,16 +30,25 @@ buildPythonPackage rec {
     # Dependency installation in setup.py doesn't work
     echo -n > requirements.txt
     substituteInPlace setup.cfg \
-      --replace "--cov=napalm_procurve --cov-report term-missing -vs --pylama" ""
+      --replace " --pylama" ""
   '';
 
-  nativeBuildInputs = [ pip ];
+  build-system = [
+    setuptools
+    pip
+  ];
 
   buildInputs = [ napalm ];
 
-  propagatedBuildInputs = [ netmiko ];
+  dependencies = [
+    netmiko
+    standard-telnetlib
+  ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
 
   disabledTests = [
     # AssertionError: Some methods vary.
@@ -53,6 +65,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "HP ProCurve Driver for NAPALM automation frontend";
     homepage = "https://github.com/napalm-automation-community/napalm-hp-procurve";
+    changelog = "https://github.com/napalm-automation-community/napalm-hp-procurve/releases/tag/${src.tag}";
     license = licenses.asl20;
     maintainers = [ ];
   };
