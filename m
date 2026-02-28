From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-manilaclient: 5.7.1 -> 6.0.0
Date: Sat, 28 Feb 2026 00:49:57 +0000
Message-ID: <495047.patch.be4998500d74@nixpkgs.nixlore.dev>
In-Reply-To: <495047@nixpkgs.nixlore.dev>
References: <495047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495047/commits/be4998500d742a0ad31887be96084e1c33f3df1a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-manilaclient/default.nix           | 24 +++++++++----------
 .../python-manilaclient/tests.nix             | 16 ++++++++-----
 2 files changed, 21 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/python-manilaclient/default.nix b/pkgs/development/python-modules/python-manilaclient/default.nix
index cf794ff891e6..106d4755dd99 100644
--- a/pkgs/development/python-modules/python-manilaclient/default.nix
+++ b/pkgs/development/python-modules/python-manilaclient/default.nix
@@ -1,34 +1,33 @@
 {
   lib,
   buildPythonPackage,
+  callPackage,
+  debtcollector,
   fetchPypi,
-  pbr,
+  keystoneauth1,
   openstackdocstheme,
+  osc-lib,
   oslo-config,
   oslo-log,
   oslo-serialization,
   oslo-utils,
+  pbr,
   prettytable,
   requests,
   setuptools,
   sphinxHook,
   sphinxcontrib-programoutput,
-  babel,
-  osc-lib,
-  python-keystoneclient,
-  debtcollector,
-  callPackage,
 }:
 
 buildPythonPackage rec {
   pname = "python-manilaclient";
-  version = "5.7.1";
+  version = "6.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "python_manilaclient";
     inherit version;
-    hash = "sha256-BdFUVnvSX7yitHSlP/GzD2jzvF8vh9B4QVVQrqYwW9Q=";
+    hash = "sha256-EQwsbwZzFXE+KKDH2SxlC6G8oFvdXo2bK4bJKJZfrVw=";
   };
 
   build-system = [
@@ -41,17 +40,16 @@ buildPythonPackage rec {
   sphinxBuilders = [ "man" ];
 
   dependencies = [
-    pbr
+    debtcollector
+    keystoneauth1
+    osc-lib
     oslo-config
     oslo-log
     oslo-serialization
     oslo-utils
+    pbr
     prettytable
     requests
-    babel
-    osc-lib
-    python-keystoneclient
-    debtcollector
   ];
 
   # Checks moved to 'passthru.tests' to workaround infinite recursion
diff --git a/pkgs/development/python-modules/python-manilaclient/tests.nix b/pkgs/development/python-modules/python-manilaclient/tests.nix
index 6af755e27495..47c17f976b8c 100644
--- a/pkgs/development/python-modules/python-manilaclient/tests.nix
+++ b/pkgs/development/python-modules/python-manilaclient/tests.nix
@@ -1,11 +1,13 @@
 {
   buildPythonPackage,
+  ddt,
+  fixtures,
   python-manilaclient,
+  python-openstackclient,
+  requests-mock,
   stestr,
-  ddt,
   tempest,
-  mock,
-  python-openstackclient,
+  testtools,
 }:
 
 buildPythonPackage {
@@ -17,12 +19,14 @@ buildPythonPackage {
   dontInstall = true;
 
   nativeCheckInputs = [
+    ddt
+    fixtures
     python-manilaclient
+    python-openstackclient
+    requests-mock
     stestr
-    ddt
     tempest
-    mock
-    python-openstackclient
+    testtools
   ];
 
   checkPhase = ''
