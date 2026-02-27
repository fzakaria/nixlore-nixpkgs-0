From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] devpi-ldap: fix build
Date: Fri, 27 Feb 2026 19:15:42 +0000
Message-ID: <494912.patch.c6a270fcbcb8@nixpkgs.nixlore.dev>
In-Reply-To: <494912@nixpkgs.nixlore.dev>
References: <494912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494912/commits/c6a270fcbcb892d33c8fdcde128230d35f9075fc
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/devpi-ldap/default.nix     | 35 +++++++++++--------
 1 file changed, 21 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/devpi-ldap/default.nix b/pkgs/development/python-modules/devpi-ldap/default.nix
index d5cb45aa8995..b70a21907067 100644
--- a/pkgs/development/python-modules/devpi-ldap/default.nix
+++ b/pkgs/development/python-modules/devpi-ldap/default.nix
@@ -1,17 +1,21 @@
 {
   lib,
   buildPythonPackage,
-  devpi-server,
   fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  devpi-server,
   ldap3,
-  mock,
+  pyyaml,
+
+  # tests
+  packaging-legacy,
   pytest-cov-stub,
+  pytest-mock,
   pytestCheckHook,
-  pythonOlder,
-  pythonAtLeast,
-  pyyaml,
-  setuptools,
-  setuptools-changelog-shortener,
   webtest,
 }:
 
@@ -20,9 +24,6 @@ buildPythonPackage (finalAttrs: {
   version = "2.1.1-unstable-2026-01-22";
   pyproject = true;
 
-  # build-system broken for 3.14, package incompatible <3.13
-  disabled = pythonOlder "3.13" || pythonAtLeast "3.14";
-
   src = fetchFromGitHub {
     owner = "devpi";
     repo = "devpi-ldap";
@@ -30,27 +31,33 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-2LpreWmG6WMRrc5L7ylSej5Ce6VhfNDAW2eoJ76D49o=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"setuptools_changelog_shortener",' ""
+  '';
+
   build-system = [
     setuptools
-    setuptools-changelog-shortener
   ];
 
   dependencies = [
     devpi-server
-    pyyaml
     ldap3
+    pyyaml
   ];
 
   nativeCheckInputs = [
-    devpi-server
-    mock
+    packaging-legacy
     pytest-cov-stub
+    pytest-mock
     pytestCheckHook
     webtest
   ];
 
   pythonImportsCheck = [ "devpi_ldap" ];
 
+  passthru.skipBulkUpdate = true; # avoid reversion to previous stable version
+
   meta = {
     description = "LDAP authentication for devpi-server";
     homepage = "https://github.com/devpi/devpi-ldap";
