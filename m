From: =?utf-8?q?Th=C3=A9o_Bori?= <theobori@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dataclass-csv: 1.4.0 -> 1.4.1
Date: Sat, 28 Feb 2026 15:24:51 +0000
Message-ID: <495234.patch.de1f7d90b636@nixpkgs.nixlore.dev>
In-Reply-To: <495234@nixpkgs.nixlore.dev>
References: <495234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495234/commits/de1f7d90b636b29a1efa6787503f08cdbc6df15a
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dataclass-csv/default.nix    | 17 ++++-------------
 .../dataclass-csv/deprecated_dependency.patch   | 15 ---------------
 2 files changed, 4 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/development/python-modules/dataclass-csv/deprecated_dependency.patch

diff --git a/pkgs/development/python-modules/dataclass-csv/default.nix b/pkgs/development/python-modules/dataclass-csv/default.nix
index d229b2d017d4..1f59d098e87e 100644
--- a/pkgs/development/python-modules/dataclass-csv/default.nix
+++ b/pkgs/development/python-modules/dataclass-csv/default.nix
@@ -3,31 +3,22 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
-  distutils,
-  setuptools,
+  hatchling,
 }:
 buildPythonPackage rec {
   pname = "dataclass-csv";
-  version = "1.4.0";
+  version = "1.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dfurtado";
     repo = "dataclass-csv";
     tag = version;
-    hash = "sha256-XDvQrKUtg5ptkF36xGlykhc395pmjBP/19m0EPDyaOM=";
+    hash = "sha256-hDnuPg5xniybR2J91KnJxSlOI+dWzUPQJtYKfqsNCvw=";
   };
 
-  patches = [
-    ./deprecated_dependency.patch
-  ];
-
   build-system = [
-    setuptools
-  ];
-
-  dependencies = [
-    distutils
+    hatchling
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/dataclass-csv/deprecated_dependency.patch b/pkgs/development/python-modules/dataclass-csv/deprecated_dependency.patch
deleted file mode 100644
index 32e518788892..000000000000
--- a/pkgs/development/python-modules/dataclass-csv/deprecated_dependency.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/setup.py b/setup.py
-index b998ace..4fa4b90 100644
---- a/setup.py
-+++ b/setup.py
-@@ -13,9 +13,7 @@ with open("HISTORY.md") as history_file:
- 
- requirements = []
- 
--setup_requirements = [
--    "pytest-runner",
--]
-+setup_requirements = []
- 
- test_requirements = [
-     "pytest",
