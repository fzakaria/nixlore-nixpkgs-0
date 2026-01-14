From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.memory-allocator: 0.1.4 -> 0.2.0
Date: Wed, 14 Jan 2026 12:36:04 +0000
Message-ID: <480026.patch.0c8d3abcecbd@nixpkgs.nixlore.dev>
In-Reply-To: <480026@nixpkgs.nixlore.dev>
References: <480026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480026/commits/0c8d3abcecbddf0e9b5b01a86968e9ef231a9c37
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/memory-allocator/default.nix   | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/memory-allocator/default.nix b/pkgs/development/python-modules/memory-allocator/default.nix
index 50846d0c09b8..4b0f1628de62 100644
--- a/pkgs/development/python-modules/memory-allocator/default.nix
+++ b/pkgs/development/python-modules/memory-allocator/default.nix
@@ -2,6 +2,8 @@
   lib,
   fetchPypi,
   buildPythonPackage,
+  pkg-config,
+  meson-python,
   cython,
 
   # Reverse dependency
@@ -10,15 +12,22 @@
 
 buildPythonPackage rec {
   pname = "memory-allocator";
-  version = "0.1.4";
-  format = "setuptools";
+  version = "0.2.0";
+  pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "memory_allocator";
-    hash = "sha256-1gkhawMDGWfitFqASxL/kClXj07AGf3kLPau1soJ7+Q=";
+    hash = "sha256-Z108kQGduYyXRB3nPVxkiCHlroE/P1TNCYY9R0tI/iY=";
   };
 
+  nativeBuildInputs = [ pkg-config ];
+
+  build-system = [
+    meson-python
+    cython
+  ];
+
   propagatedBuildInputs = [ cython ];
 
   pythonImportsCheck = [ "memory_allocator" ];
