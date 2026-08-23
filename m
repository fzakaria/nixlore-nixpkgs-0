From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] python3Packages.types-psutil: 7.2.1.20260116 -> 7.2.2.20260518
Date: Sun, 23 Aug 2026 23:51:55 +0000
Message-ID: <555900.patch.5925682b6fad@nixpkgs.nixlore.dev>
In-Reply-To: <555900@nixpkgs.nixlore.dev>
References: <555900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555900/commits/5925682b6fadda50b76149fd9456a89aacc167f0
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/types-psutil/default.nix       | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/types-psutil/default.nix b/pkgs/development/python-modules/types-psutil/default.nix
index d740c0e012f2..0eb6c9b28a95 100644
--- a/pkgs/development/python-modules/types-psutil/default.nix
+++ b/pkgs/development/python-modules/types-psutil/default.nix
@@ -2,19 +2,22 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "types-psutil";
-  version = "7.2.1.20260116";
-  format = "setuptools";
+  version = "7.2.2.20260518";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "types_psutil";
-    inherit version;
-    hash = "sha256-RmG+XV16zV2K+wKpLQUWCmy7LOdHIyRbUfe6ff25+YE=";
+    inherit (finalAttrs) version;
+    hash = "sha256-n4JfYxRjpbTSbxn2OuvJ7CXwEUDWVQJvOtimeEH5szE=";
   };
 
+  build-system = [ setuptools ];
+
   # Module doesn't have tests
   doCheck = false;
 
@@ -26,4 +29,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
-}
+})
