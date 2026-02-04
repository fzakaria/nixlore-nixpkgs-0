From: "Christoph Jabs" <contact@christophjabs.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] python3Packages.python-sat: use finalAttrs
Date: Wed, 04 Feb 2026 14:40:46 +0000
Message-ID: <486938.patch.26b3fbc4ce2c@nixpkgs.nixlore.dev>
In-Reply-To: <486938@nixpkgs.nixlore.dev>
References: <486938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486938/commits/26b3fbc4ce2c491823c53c966822502c2bdced81
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-sat/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-sat/default.nix b/pkgs/development/python-modules/python-sat/default.nix
index 2ff96012e945..8f7b2f14618d 100644
--- a/pkgs/development/python-modules/python-sat/default.nix
+++ b/pkgs/development/python-modules/python-sat/default.nix
@@ -7,7 +7,7 @@
   pypblib,
   pytestCheckHook,
 }:
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python-sat";
   version = "1.8.dev28";
   pyproject = true;
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   src = fetchPypi {
-    inherit version;
+    inherit (finalAttrs) version;
     pname = "python_sat";
     hash = "sha256-eFBUismC7x2+ng+8rbXxZTis/xNKSx2I/lVkCbx4dgo=";
   };
@@ -57,4 +57,4 @@ buildPythonPackage rec {
     ];
     platforms = lib.platforms.all;
   };
-}
+})
