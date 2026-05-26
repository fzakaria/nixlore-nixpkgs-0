From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] python3Packages.bleak: 2.1.1 -> 3.0.2
Date: Tue, 26 May 2026 10:11:16 +0000
Message-ID: <524400.patch.5774eb94f708@nixpkgs.nixlore.dev>
In-Reply-To: <524400@nixpkgs.nixlore.dev>
References: <524400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524400/commits/5774eb94f7085588a6fcc48b7370d95f44c4bd2e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hbldh/bleak/compare/v2.1.1...v3.0.2

Changelog: https://github.com/hbldh/bleak/blob/v3.0.2/CHANGELOG.rst
---
 .../python-modules/bleak/default.nix          | 25 +++++++------------
 1 file changed, 9 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/bleak/default.nix b/pkgs/development/python-modules/bleak/default.nix
index 9da47d95301b..3a656e050ad9 100644
--- a/pkgs/development/python-modules/bleak/default.nix
+++ b/pkgs/development/python-modules/bleak/default.nix
@@ -1,40 +1,36 @@
 {
   lib,
   stdenv,
-  buildPythonPackage,
-  fetchFromGitHub,
   bluez,
-  pythonOlder,
-
-  # build-system
-  poetry-core,
-
-  # dependencies
+  buildPythonPackage,
   bumble,
   dbus-fast,
+  fetchFromGitHub,
   pyobjc-core,
   pyobjc-framework-CoreBluetooth,
   pyobjc-framework-libdispatch,
-  typing-extensions,
-
   pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
+  pythonOlder,
+  uv-build,
 }:
 
 buildPythonPackage rec {
   pname = "bleak";
-  version = "2.1.1";
+  version = "3.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hbldh";
     repo = "bleak";
     tag = "v${version}";
-    hash = "sha256-zplCwm0LxDTbNvjWK6VYEFe0Azd2ginkoPZpV7Tpv20=";
+    hash = "sha256-I+nN3/KKF0PC9TO8SULXX1oOGUokYa2tlPVfEJ/0mbY=";
   };
 
   postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.10.9,<0.11.0" "uv_build"
     substituteInPlace pyproject.toml \
       --replace-fail "ignore:Couldn't import C tracer:coverage.exceptions.CoverageWarning" ""
   ''
@@ -46,7 +42,7 @@ buildPythonPackage rec {
         '"${lib.getExe' bluez "bluetoothctl"}"'
   '';
 
-  build-system = [ poetry-core ];
+  build-system = [ uv-build ];
 
   dependencies = [
   ]
@@ -57,9 +53,6 @@ buildPythonPackage rec {
     pyobjc-core
     pyobjc-framework-CoreBluetooth
     pyobjc-framework-libdispatch
-  ]
-  ++ lib.optionals (pythonOlder "3.12") [
-    typing-extensions
   ];
 
   nativeCheckInputs = [
