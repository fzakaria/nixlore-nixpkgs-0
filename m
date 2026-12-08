From: "locnide" <locnide@alpaga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.hvplot: remove test deactivation
Date: Tue, 08 Dec 2026 14:43:07 +0000
Message-ID: <599363.patch.356c0714de7b@nixpkgs.nixlore.dev>
In-Reply-To: <599363@nixpkgs.nixlore.dev>
References: <599363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599363/commits/356c0714de7b00dcdd272c63ad9586770f43ac31
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hvplot tests have been reworked and now all tests pass
---
 .../python-modules/hvplot/default.nix         | 22 -------------------
 1 file changed, 22 deletions(-)

diff --git a/pkgs/development/python-modules/hvplot/default.nix b/pkgs/development/python-modules/hvplot/default.nix
index a22d335f405b..e30e0978e98b 100644
--- a/pkgs/development/python-modules/hvplot/default.nix
+++ b/pkgs/development/python-modules/hvplot/default.nix
@@ -77,28 +77,6 @@ buildPythonPackage (finalAttrs: {
     xarray
   ];
 
-  disabledTests = [
-    # Legacy dask-expr implementation is deprecated
-    # NotImplementedError: The legacy implementation is no longer supported
-    "test_dask_dataframe_patched"
-    "test_dask_series_patched"
-  ];
-
-  disabledTestPaths = [
-    # Legacy dask-expr implementation is deprecated
-    # NotImplementedError: The legacy implementation is no longer supported
-    "hvplot/tests/plotting/testcore.py"
-    "hvplot/tests/testcharts.py"
-    "hvplot/tests/testgeowithoutgv.py"
-
-    # All of the following below require xarray.tutorial files that require
-    # downloading files from the internet (not possible in the sandbox).
-    "hvplot/tests/testgeo.py"
-    "hvplot/tests/testinteractive.py"
-    "hvplot/tests/testui.py"
-    "hvplot/tests/testutil.py"
-  ];
-
   # need to set MPLBACKEND=agg for headless matplotlib for darwin
   # https://github.com/matplotlib/matplotlib/issues/26292
   preCheck = ''
