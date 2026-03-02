From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-fullykiosk: 0.0.14 -> 0.0.15
Date: Mon, 02 Mar 2026 19:10:11 +0000
Message-ID: <495916.patch.601b4453bd07@nixpkgs.nixlore.dev>
In-Reply-To: <495916@nixpkgs.nixlore.dev>
References: <495916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495916/commits/601b4453bd07cbf2018cddd5a1cda39be205c6cb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cgarwood/python-fullykiosk/compare/0.0.14...0.0.15

Changelog: https://github.com/cgarwood/python-fullykiosk/releases/tag/0.0.15
---
 .../python-modules/python-fullykiosk/default.nix      | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-fullykiosk/default.nix b/pkgs/development/python-modules/python-fullykiosk/default.nix
index e9ffa600bd77..d2fda10794b6 100644
--- a/pkgs/development/python-modules/python-fullykiosk/default.nix
+++ b/pkgs/development/python-modules/python-fullykiosk/default.nix
@@ -3,21 +3,24 @@
   aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "python-fullykiosk";
-  version = "0.0.14";
-  format = "setuptools";
+  version = "0.0.15";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cgarwood";
     repo = "python-fullykiosk";
     tag = version;
-    hash = "sha256-+JBgBi05zNgIt2cXlHjFPI6nBFR7SpMCWIQHKtnZeX4=";
+    hash = "sha256-t/o4yRIh/r6cocEJ7c9oOa/C7RE3ZltkpzsCKS/dJHY=";
   };
 
-  propagatedBuildInputs = [ aiohttp ];
+  build-system = [ setuptools ];
+
+  dependencies = [ aiohttp ];
 
   # Module has no tests
   doCheck = false;
