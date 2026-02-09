From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] python3.pkgs.xarray: fix disabled tests attribute & comments
Date: Mon, 09 Feb 2026 21:54:33 +0000
Message-ID: <488875.patch.ed6c681f8ebb@nixpkgs.nixlore.dev>
In-Reply-To: <488875@nixpkgs.nixlore.dev>
References: <488875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488875/commits/ed6c681f8ebb73eb7f7e059e444307815d76a771
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A fixup to:
https://github.com/NixOS/nixpkgs/commit/0871428740c879a3eef0f399e8265ab6947df500
---
 pkgs/development/python-modules/xarray/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/xarray/default.nix b/pkgs/development/python-modules/xarray/default.nix
index bba1c51cc8a5..ce462aba7332 100644
--- a/pkgs/development/python-modules/xarray/default.nix
+++ b/pkgs/development/python-modules/xarray/default.nix
@@ -102,6 +102,8 @@ buildPythonPackage rec {
   ];
 
   disabledTestPaths = [
+    # The following 3 are reported upstream here:
+    # https://github.com/pydata/xarray/issues/11051
     "xarray/tests/test_dataarray.py::TestDataArray::test_curvefit_helpers" # Failed: DID NOT RAISE <class 'ValueError'>
     "xarray/tests/test_duck_array_ops.py::test_extension_array_attr" # NotImplementedError: (CategoricalDtype(categories=['cat1', 'cat2', 'cat3'],...
     "xarray/tests/test_variable.py::TestIndexVariable::test_concat_periods" # ValueError: Could not convert <xarray.IndexVariable 't' (t: 5)> Size: 40B
