From: "Lee Bousfield" <ljbousfield@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rabbit: fix build
Date: Sat, 15 Nov 2025 21:48:52 +0000
Message-ID: <462050.patch.4bdee80b92a6@nixpkgs.nixlore.dev>
In-Reply-To: <462050@nixpkgs.nixlore.dev>
References: <462050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462050/commits/4bdee80b92a65ffb04b1828f8da1a33b56fe48d7
X-GitHub-Login: PlasmaPower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rabbit/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ra/rabbit/package.nix b/pkgs/by-name/ra/rabbit/package.nix
index 5ab6cf396bf4..17a4cabcb733 100644
--- a/pkgs/by-name/ra/rabbit/package.nix
+++ b/pkgs/by-name/ra/rabbit/package.nix
@@ -21,6 +21,13 @@ let
             hash = "sha256-tCN+17P90KSIJ5LmjvJUXVuqUKyju0WqffRoE4rY+U0=";
           };
 
+          # Preserve the postPatch for this scikit-learn version
+          postPatch = ''
+            substituteInPlace meson.build --replace-fail \
+              "run_command('sklearn/_build_utils/version.py', check: true).stdout().strip()," \
+              "'${version}',"
+          '';
+
           # There are 2 tests that are failing, disabling the tests for now.
           # - test_csr_polynomial_expansion_index_overflow[csr_array-False-True-2-65535]
           # - test_csr_polynomial_expansion_index_overflow[csr_array-False-True-3-2344]
@@ -50,6 +57,7 @@ python3'.pkgs.buildPythonApplication {
   pythonRelaxDeps = [
     "joblib"
     "numpy"
+    "pandas"
     "requests"
     "scikit-learn"
     "scipy"
