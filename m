From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] python3Packages.xarray: fix removed hdf5.szipSupport
Date: Sat, 07 Nov 2026 00:43:57 +0000
Message-ID: <584219.patch.15279963d577@nixpkgs.nixlore.dev>
In-Reply-To: <584219@nixpkgs.nixlore.dev>
References: <584219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584219/commits/15279963d5776939daf2417be8da4a94b6367c50
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xarray/default.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/xarray/default.nix b/pkgs/development/python-modules/xarray/default.nix
index 38b494325cd2..4085dd029661 100644
--- a/pkgs/development/python-modules/xarray/default.nix
+++ b/pkgs/development/python-modules/xarray/default.nix
@@ -114,16 +114,9 @@ buildPythonPackage (finalAttrs: {
   ++ finalAttrs.finalPackage.optional-dependencies.io
   ++ finalAttrs.finalPackage.optional-dependencies.accel
   ++ finalAttrs.finalPackage.optional-dependencies.etc
-  ++ finalAttrs.finalPackage.optional-dependencies.parallel
+  ++ finalAttrs.finalPackage.optional-dependencies.parallel;
   # Not adding optional-dependencies.viz because adding cartopy causes infinite
   # recursion, and doesn't cause more tests to be collected.
-  ;
-  pytestFlags = lib.optionals (!h5py.hdf5.szipSupport) [
-    "-k"
-    # Our h5py is built with hdf5 that is built without szip support, so we
-    # skip these tests
-    "not szip"
-  ];
 
   pythonImportsCheck = [ "xarray" ];
 
