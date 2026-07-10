From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pandas-stubs: 2.3.3.260113 -> 3.0.3.260530
Date: Fri, 10 Jul 2026 16:05:15 +0000
Message-ID: <540420.patch.b20b6d4a1ea8@nixpkgs.nixlore.dev>
In-Reply-To: <540420@nixpkgs.nixlore.dev>
References: <540420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540420/commits/b20b6d4a1ea871c3f98057cdd9c7c6a1ada759c9
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pandas-stubs/default.nix           | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pandas-stubs/default.nix b/pkgs/development/python-modules/pandas-stubs/default.nix
index c4003e943cac..e77851a61808 100644
--- a/pkgs/development/python-modules/pandas-stubs/default.nix
+++ b/pkgs/development/python-modules/pandas-stubs/default.nix
@@ -35,14 +35,14 @@
 
 buildPythonPackage rec {
   pname = "pandas-stubs";
-  version = "2.3.3.260113";
+  version = "3.0.3.260530";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pandas-dev";
     repo = "pandas-stubs";
     tag = "v${version}";
-    hash = "sha256-DJS3aG79IZowiTqHeOEgDdlH9Z1SXrbZ7yplCrFTtzw=";
+    hash = "sha256-vPXz4ibNbFE2B14pkGPN5EDAwhA92VgFXzMLR9da6WQ=";
   };
 
   build-system = [ poetry-core ];
@@ -78,12 +78,19 @@ buildPythonPackage rec {
     # Missing dependencies, error and warning checks
     "test_all_read_without_lxml_dtype_backend" # pyarrow.orc
     "test_orc" # pyarrow.orc
+    "test_iceberg" # pyiceberg
     "test_plotting" # UserWarning: No artists with labels found to put in legend.
     "test_spss" # FutureWarning: ChainedAssignmentError: behaviour will change in pandas 3.0!
     "test_show_version"
     # FutureWarning: In the future `np.bool` will be defined as the corresponding...
     "test_timedelta_cmp"
     "test_timestamp_cmp"
+    # DeprecationWarning: The 'generic' unit for NumPy timedelta is deprecated
+    "test_timedelta_properties_methods"
+    "test_sparse_dtype"
+    "test_sparse_dtype_fill_value_subtype_compatibility"
+    "test_isna"
+    "test_timedelta_range"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "test_clipboard" # FileNotFoundError: [Errno 2] No such file or directory: 'pbcopy'
