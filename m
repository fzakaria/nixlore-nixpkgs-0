From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.fqdn: 1.5.1 -> 1.6.0
Date: Wed, 30 Sep 2026 11:17:29 +0000
Message-ID: <568601.patch.8fd00d19f98f@nixpkgs.nixlore.dev>
In-Reply-To: <568601@nixpkgs.nixlore.dev>
References: <568601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568601/commits/8fd00d19f98f1706dbc0662fc2c1d05fb8645bc1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ypcrts/fqdn/compare/v1.6.0...v1.6.0

Changelog: https://github.com/ypcrts/fqdn/releases/tag/v1.6.0
---
 pkgs/development/python-modules/fqdn/default.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/fqdn/default.nix b/pkgs/development/python-modules/fqdn/default.nix
index 067e2d7c8466..adb72ed28334 100644
--- a/pkgs/development/python-modules/fqdn/default.nix
+++ b/pkgs/development/python-modules/fqdn/default.nix
@@ -3,20 +3,27 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
+  setuptools,
+  setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "fqdn";
-  version = "1.5.1";
-  format = "setuptools";
+  version = "1.6.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ypcrts";
     repo = "fqdn";
-    rev = "v${version}";
-    hash = "sha256-T0CdWWr8p3JVhp3nol5hyxsrD3951JE2EDpFt+m+3bE=";
+    tag = "v${version}";
+    hash = "sha256-NwWX4qJWBQuP4gdPOuGVnx56IH2b6cfaBXIIK9uvi98=";
   };
 
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "fqdn" ];
@@ -24,6 +31,7 @@ buildPythonPackage rec {
   meta = {
     description = "RFC-compliant FQDN validation and manipulation";
     homepage = "https://github.com/ypcrts/fqdn";
+    changelog = "https://github.com/ypcrts/fqdn/releases/tag/v${version}";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ fab ];
   };
