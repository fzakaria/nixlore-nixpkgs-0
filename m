From: "Gon Solo" <gonsolo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Format, add maintainer.
Date: Thu, 04 Dec 2025 18:57:29 +0000
Message-ID: <467894.patch.4ea096128be9@nixpkgs.nixlore.dev>
In-Reply-To: <467894@nixpkgs.nixlore.dev>
References: <467894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467894/commits/4ea096128be906f6be3ae0241a5657e89b60a344
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   |  6 ++++++
 pkgs/by-name/gd/gdstk/package.nix | 28 ++++++++++++++++++++--------
 2 files changed, 26 insertions(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9fb4f3493ab8..568a0ce6e37a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9668,6 +9668,12 @@
     githubId = 58785758;
     name = "Tim Lanzinger";
   };
+  gonsolo = {
+    email = "gonsolo@gmail.com";
+    github = "gonsolo";
+    githubId = 2041764;
+    name = "Andreas Wendleder";
+  };
   Gonzih = {
     email = "gonzih@gmail.com";
     github = "Gonzih";
diff --git a/pkgs/by-name/gd/gdstk/package.nix b/pkgs/by-name/gd/gdstk/package.nix
index 4a2c9645ab5e..87e25628db7d 100644
--- a/pkgs/by-name/gd/gdstk/package.nix
+++ b/pkgs/by-name/gd/gdstk/package.nix
@@ -1,4 +1,13 @@
-{ lib, stdenv, fetchFromGitHub, cmake, zlib, qhull, python3Packages, ... }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  zlib,
+  qhull,
+  python3Packages,
+  ...
+}:
 
 # Since gdstk is primarily a Python package, we use the specific build function.
 with python3Packages;
@@ -13,28 +22,31 @@ buildPythonPackage rec {
     owner = "heitzmann";
     repo = "gdstk";
     rev = "v${version}";
-    # !! IMPORTANT !! 
+    # !! IMPORTANT !!
     # REPLACE THIS HASH. Nix will tell you the correct one if the build fails,
     # or you can prefetch it.
-    hash = "sha256-soU+6EbyOkHGvVq230twiRzywOskhkkXFr5akBpvgBw="; 
+    hash = "sha256-soU+6EbyOkHGvVq230twiRzywOskhkkXFr5akBpvgBw=";
   };
-  
+
   # Dependencies for the C++ library (which the Python module links against)
-  buildInputs = [ zlib qhull ];
+  buildInputs = [
+    zlib
+    qhull
+  ];
 
   # Build tools needed for the C++ parts (CMake)
   nativeBuildInputs = [ cmake ];
 
   # Dependencies required by the Python module at runtime
-  propagatedBuildInputs = [ numpy ]; 
+  propagatedBuildInputs = [ numpy ];
 
   # The meta attributes are crucial for Nixpkgs acceptance
   meta = with lib; {
     # Short, capitalized sentence, no trailing period.
-    description = "C++ library and Python module for creation and manipulation of GDSII and OASIS files"; 
+    description = "C++ library and Python module for creation and manipulation of GDSII and OASIS files";
     homepage = "https://github.com/heitzmann/gdstk";
     license = licenses.bsl11; # Boost Software License 1.0 (BSL-1.0)
     # Add your maintainer handle (e.g., maintainers.gonsolo)
-    maintainers = with maintainers; [ ]; 
+    maintainers = [ maintainers.gonsolo ];
   };
 }
