From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pendulum: refactor
Date: Fri, 15 Aug 2025 00:05:47 +0000
Message-ID: <433845.patch.e7125b42edad@nixpkgs.nixlore.dev>
In-Reply-To: <433845@nixpkgs.nixlore.dev>
References: <433845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433845/commits/e7125b42edad5ede55e33edaa14a64fec3af17b9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pendulum/default.nix       | 33 ++++++-------------
 1 file changed, 10 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/pendulum/default.nix b/pkgs/development/python-modules/pendulum/default.nix
index d1070a79a376..7be6fbd26ef1 100644
--- a/pkgs/development/python-modules/pendulum/default.nix
+++ b/pkgs/development/python-modules/pendulum/default.nix
@@ -4,25 +4,15 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch,
-  pythonOlder,
+  iconv,
   isPyPy,
-
-  # build-system
   poetry-core,
-  rustPlatform,
-
-  # native dependencies
-  iconv,
-
-  # dependencies
-  importlib-resources,
+  pytestCheckHook,
   python-dateutil,
+  pytz,
+  rustPlatform,
   time-machine,
   tzdata,
-
-  # tests
-  pytestCheckHook,
-  pytz,
 }:
 
 buildPythonPackage rec {
@@ -44,7 +34,7 @@ buildPythonPackage rec {
     hash = "sha256-F5bCuvI8DcyeUTS7UyYBixCjuGFKGOXPw8HLVlYKuxA=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     poetry-core
     rustPlatform.maturinBuildHook
     rustPlatform.cargoSetupHook
@@ -52,13 +42,9 @@ buildPythonPackage rec {
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ iconv ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     python-dateutil
     tzdata
-  ]
-  ++ lib.optional (!isPyPy) [ time-machine ]
-  ++ lib.optionals (pythonOlder "3.9") [
-    importlib-resources
   ];
 
   pythonImportsCheck = [ "pendulum" ];
@@ -66,7 +52,8 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pytz
-  ];
+  ]
+  ++ lib.optional (!isPyPy) [ time-machine ];
 
   disabledTestPaths = [
     "tests/benchmarks"
@@ -77,9 +64,9 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
-    description = "Python datetimes made easy";
+    description = "Drop-in replacement for the standard datetime";
     homepage = "https://github.com/sdispater/pendulum";
-    changelog = "https://github.com/sdispater/pendulum/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/sdispater/pendulum/blob/${src.tag}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = [ ];
   };
