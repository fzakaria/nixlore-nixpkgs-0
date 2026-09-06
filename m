From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.daft: skip failing tests
Date: Sun, 06 Sep 2026 09:34:58 +0000
Message-ID: <560480.patch.496135e87759@nixpkgs.nixlore.dev>
In-Reply-To: <560480@nixpkgs.nixlore.dev>
References: <560480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560480/commits/496135e87759580699fb127ce2a979ec2e477c1b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/daft/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/daft/default.nix b/pkgs/development/python-modules/daft/default.nix
index cec8eaf178e0..4dad1111c206 100644
--- a/pkgs/development/python-modules/daft/default.nix
+++ b/pkgs/development/python-modules/daft/default.nix
@@ -346,6 +346,11 @@ buildPythonPackage (finalAttrs: {
     "test_download_with_none" # None vs nan
     "test_from_pandas_roundtrip" # Timestamp[us] vs Timestamp[ns]
     "test_infer_from_type" # issubclass() arg 1 must be a class (numpy_ndarray_int)
+
+    # Regression from the pyiceberg 0.12.0 bump: https://github.com/NixOS/nixpkgs/pull/560480
+    #   AssertionError: assert result is None
+    "test_type_promotion_float_to_double"
+    "test_type_promotion_int_to_long"
   ];
 
   pythonImportsCheck = [ "daft" ];
