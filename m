From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pandas-stubs: pin pytest to 9.0
Date: Wed, 29 Jul 2026 10:45:29 +0000
Message-ID: <547049.patch.0eae600beb22@nixpkgs.nixlore.dev>
In-Reply-To: <547049@nixpkgs.nixlore.dev>
References: <547049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547049/commits/0eae600beb2252c0c01b5aec91741e0669c46621
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0f00451ae0701aa51d0a9e3c013e11ab3a09b0cb)
---
 .../python-modules/pandas-stubs/default.nix          | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pandas-stubs/default.nix b/pkgs/development/python-modules/pandas-stubs/default.nix
index c4003e943cac..20825643130c 100644
--- a/pkgs/development/python-modules/pandas-stubs/default.nix
+++ b/pkgs/development/python-modules/pandas-stubs/default.nix
@@ -12,7 +12,8 @@
   types-pytz,
 
   # tests
-  pytestCheckHook,
+  # pytestCheckHook,
+  pytest9_0CheckHook,
   beautifulsoup4,
   html5lib,
   jinja2,
@@ -32,7 +33,14 @@
   xarray,
   xlsxwriter,
 }:
-
+let
+  # pytest 9.1 turns non-list/tuple argvalues in @parametrize into
+  # PytestRemovedIn10Warning, which pandas-stubs' warning filter treats
+  # as a fatal error during test collection.
+  # Pin to 9.0 until upstream converts the affected
+  # generators to lists/tuples
+  pytestCheckHook = pytest9_0CheckHook;
+in
 buildPythonPackage rec {
   pname = "pandas-stubs";
   version = "2.3.3.260113";
