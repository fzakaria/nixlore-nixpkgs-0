From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dataclass-csv: patch version
Date: Sat, 24 Oct 2026 10:12:17 +0000
Message-ID: <578256.patch.3b0c8c41d262@nixpkgs.nixlore.dev>
In-Reply-To: <578256@nixpkgs.nixlore.dev>
References: <578256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578256/commits/3b0c8c41d262e9a0d860cf859f0d6f8eb5ea19e3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dataclass-csv/default.nix        | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/dataclass-csv/default.nix b/pkgs/development/python-modules/dataclass-csv/default.nix
index 1f59d098e87e..b604664e9a1d 100644
--- a/pkgs/development/python-modules/dataclass-csv/default.nix
+++ b/pkgs/development/python-modules/dataclass-csv/default.nix
@@ -2,8 +2,9 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pytestCheckHook,
   hatchling,
+  pyprojectVersionPatchHook,
+  pytestCheckHook,
 }:
 buildPythonPackage rec {
   pname = "dataclass-csv";
@@ -17,13 +18,11 @@ buildPythonPackage rec {
     hash = "sha256-hDnuPg5xniybR2J91KnJxSlOI+dWzUPQJtYKfqsNCvw=";
   };
 
-  build-system = [
-    hatchling
-  ];
+  build-system = [ hatchling ];
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
 
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "dataclass_csv" ];
 
