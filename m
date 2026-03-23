From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.segyio: fix build
Date: Mon, 23 Mar 2026 07:10:10 +0000
Message-ID: <502445.patch.48233757f759@nixpkgs.nixlore.dev>
In-Reply-To: <502445@nixpkgs.nixlore.dev>
References: <502445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502445/commits/48233757f759e1d9f24e7bf4c7f8ca0b47d9de25
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/segyio/default.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/development/python-modules/segyio/default.nix b/pkgs/development/python-modules/segyio/default.nix
index 39d37329773a..e12e895bb201 100644
--- a/pkgs/development/python-modules/segyio/default.nix
+++ b/pkgs/development/python-modules/segyio/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   ninja,
   scikit-build,
@@ -15,18 +14,7 @@ buildPythonPackage rec {
   version = "1.9.14";
   pyproject = false; # Built with cmake
 
-  patches = [
-    # Bump minimum CMake version to 3.11
-    (fetchpatch {
-      url = "https://github.com/equinor/segyio/commit/3e2cbe6ca6d4bc7d4f4d95666f5d2983836e8461.patch?full_index=1";
-      hash = "sha256-sOBHi8meMSkxEZy0AXwebAnIVPatpwQHd+4Co5zIhLQ=";
-    })
-  ];
-
   postPatch = ''
-    # Removing unecessary build dependency
-    substituteInPlace python/setup.py --replace "'pytest-runner'," ""
-
     # Fixing bug making one test fail in the python 3.10 build
     substituteInPlace python/segyio/open.py --replace \
     "cube_metrics = f.xfd.cube_metrics(iline, xline)" \
