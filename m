From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.pandas-stubs: remove test skips
Date: Tue, 26 Aug 2025 01:50:53 +0000
Message-ID: <436974.patch.dc95b3db6225@nixpkgs.nixlore.dev>
In-Reply-To: <436974@nixpkgs.nixlore.dev>
References: <436974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436974/commits/dc95b3db6225ef7f402d160f481dd6ba2bf61a47
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pandas-stubs/default.nix   | 22 ++++---------------
 1 file changed, 4 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/pandas-stubs/default.nix b/pkgs/development/python-modules/pandas-stubs/default.nix
index 7f9d51a58808..4acf1c92466b 100644
--- a/pkgs/development/python-modules/pandas-stubs/default.nix
+++ b/pkgs/development/python-modules/pandas-stubs/default.nix
@@ -77,24 +77,10 @@ buildPythonPackage {
     python-calamine
   ];
 
-  disabledTests = [
-    # Missing dependencies, error and warning checks
-    "test_all_read_without_lxml_dtype_backend" # pyarrow.orc
-    "test_orc" # pyarrow.orc
-    "test_plotting" # UserWarning: No artists with labels found to put in legend.
-    "test_spss" # FutureWarning: ChainedAssignmentError: behaviour will change in pandas 3.0!
-    "test_show_version"
-    # FutureWarning: In the future `np.bool` will be defined as the corresponding...
-    "test_timedelta_cmp"
-    "test_timestamp_cmp"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "test_clipboard" # FileNotFoundError: [Errno 2] No such file or directory: 'pbcopy'
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
-    # Disable tests for types that are not supported on aarch64 in `numpy` < 2.0
-    "test_astype_float" # `f16` and `float128`
-    "test_astype_complex" # `c32` and `complex256`
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # FileNotFoundError: [Errno 2] No such file or directory: 'pbcopy'
+    "test_clipboard"
+    "test_all_read_without_lxml_dtype_backend"
   ];
 
   pythonImportsCheck = [ "pandas" ];
