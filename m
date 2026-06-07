From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.easywatch: migrate to pyproject
Date: Sun, 07 Jun 2026 16:18:02 +0000
Message-ID: <529186.patch.384c7761d07c@nixpkgs.nixlore.dev>
In-Reply-To: <529186@nixpkgs.nixlore.dev>
References: <529186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529186/commits/384c7761d07c92b0f63e5787d6c46b75ccdc7b7a
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/easywatch/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/easywatch/default.nix b/pkgs/development/python-modules/easywatch/default.nix
index 7abe21542ebd..f20a6b7b91ca 100644
--- a/pkgs/development/python-modules/easywatch/default.nix
+++ b/pkgs/development/python-modules/easywatch/default.nix
@@ -2,13 +2,14 @@
   lib,
   fetchPypi,
   buildPythonPackage,
+  setuptools,
   watchdog,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "easywatch";
   version = "0.0.5";
-  format = "setuptools";
+  pyproject = true;
 
   __structuredAttrs = true;
 
@@ -17,7 +18,9 @@ buildPythonPackage (finalAttrs: {
     sha256 = "1b40cjigv7s9qj8hxxy6yhwv0320z7qywrigwgkasgh80q0xgphc";
   };
 
-  propagatedBuildInputs = [ watchdog ];
+  build-system = [ setuptools ];
+
+  dependencies = [ watchdog ];
 
   # There are no tests
   doCheck = false;
