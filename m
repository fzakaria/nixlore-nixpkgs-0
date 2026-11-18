From: "Luz" <luz666@daum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pysnmplib: 5.0.24 -> 6.0.0
Date: Wed, 18 Nov 2026 14:17:07 +0000
Message-ID: <589930.patch.0a8768b0aae5@nixpkgs.nixlore.dev>
In-Reply-To: <589930@nixpkgs.nixlore.dev>
References: <589930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589930/commits/0a8768b0aae5b817ab8c89cb26be976c874673bb
X-GitHub-Login: Luz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysnmp-pyasn1/default.nix         | 12 ++++++++----
 .../python-modules/pysnmp-pysmi/default.nix          | 11 ++++-------
 .../development/python-modules/pysnmplib/default.nix |  8 ++++----
 3 files changed, 16 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/pysnmp-pyasn1/default.nix b/pkgs/development/python-modules/pysnmp-pyasn1/default.nix
index 3a179b0045df..8da13f10fdbc 100644
--- a/pkgs/development/python-modules/pysnmp-pyasn1/default.nix
+++ b/pkgs/development/python-modules/pysnmp-pyasn1/default.nix
@@ -3,24 +3,28 @@
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
+  pytest-asyncio,
   pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pysnmp-pyasn1";
-  version = "1.2.0";
+  version = "2.0.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pysnmp";
     repo = "pyasn1";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-o+YVlLs0xIKOcpFANGlSSpbK3YGBDDNOdlYvH1OliYM=";
+    hash = "sha256-kgnIuPX1eA1oK61oKIPAdix7qrKWYQ9dtgGnTXqVsnE=";
   };
 
-  nativeBuildInputs = [ hatchling ];
+  build-system = [ hatchling ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+  ];
 
   pythonImportsCheck = [ "pyasn1" ];
 
diff --git a/pkgs/development/python-modules/pysnmp-pysmi/default.nix b/pkgs/development/python-modules/pysnmp-pysmi/default.nix
index f791f9b7bd00..5659afa0a65b 100644
--- a/pkgs/development/python-modules/pysnmp-pysmi/default.nix
+++ b/pkgs/development/python-modules/pysnmp-pysmi/default.nix
@@ -3,32 +3,29 @@
   buildPythonPackage,
   fetchFromGitHub,
   ply,
-  poetry-core,
+  hatchling,
   requests,
 }:
 
 buildPythonPackage rec {
   pname = "pysnmp-pysmi";
-  version = "1.1.12";
+  version = "6.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pysnmp";
     repo = "pysmi";
     tag = "v${version}";
-    hash = "sha256-dK02y8HXhwq1W6NOYsycjTpIMxoQY4qNT4n8TEycmWM=";
+    hash = "sha256-U1WKc9xQISnDA85aUGXME5cOibpijSrlocf9UMjJY2E=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
     ply
     requests
   ];
 
-  # Circular dependency with pysnmplib
-  doCheck = false;
-
   pythonImportsCheck = [ "pysmi" ];
 
   meta = {
diff --git a/pkgs/development/python-modules/pysnmplib/default.nix b/pkgs/development/python-modules/pysnmplib/default.nix
index f774b88cd33c..e19b1459af60 100644
--- a/pkgs/development/python-modules/pysnmplib/default.nix
+++ b/pkgs/development/python-modules/pysnmplib/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
+  hatchling,
   pycryptodomex,
   pysnmp-pyasn1,
   pysnmp-pysmi,
@@ -10,17 +10,17 @@
 
 buildPythonPackage rec {
   pname = "pysnmplib";
-  version = "5.0.24";
+  version = "6.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pysnmp";
     repo = "pysnmp";
     tag = "v${version}";
-    hash = "sha256-AtQqXiy943cYhHDsyz9Yk5uA4xK7Q4p21CT3X3zYzrQ=";
+    hash = "sha256-mF+fHDJ1xkFKDB0DOJHh501xTlrAzC52BzSSJ+edVTc=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ hatchling ];
 
   propagatedBuildInputs = [
     pysnmp-pysmi
