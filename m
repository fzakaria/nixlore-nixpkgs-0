From: "chemonke" <chemonke@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] added the scikit-learn postpatch from version 1.5.2 and removed the pandas==2.2.3 version constaint
Date: Sun, 16 Nov 2025 11:00:03 +0000
Message-ID: <462189.patch.d380a2318545@nixpkgs.nixlore.dev>
In-Reply-To: <462189@nixpkgs.nixlore.dev>
References: <462189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462189/commits/d380a231854521aec05367807524bd40e64041bf
X-GitHub-Login: chemonke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rabbit/package.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rabbit/package.nix b/pkgs/by-name/ra/rabbit/package.nix
index 5ab6cf396bf4..1752f43cf636 100644
--- a/pkgs/by-name/ra/rabbit/package.nix
+++ b/pkgs/by-name/ra/rabbit/package.nix
@@ -21,11 +21,17 @@ let
             hash = "sha256-tCN+17P90KSIJ5LmjvJUXVuqUKyju0WqffRoE4rY+U0=";
           };
 
-          # There are 2 tests that are failing, disabling the tests for now.
-          # - test_csr_polynomial_expansion_index_overflow[csr_array-False-True-2-65535]
-          # - test_csr_polynomial_expansion_index_overflow[csr_array-False-True-3-2344]
+          postPatch = ''
+            substituteInPlace pyproject.toml \
+              --replace-fail "numpy>=2" "numpy" 
+
+            substituteInPlace meson.build --replace-fail \
+              "run_command('sklearn/_build_utils/version.py', check: true).stdout().strip()," \
+              "'${version}',"
+          '';
           doCheck = false;
         });
+
     };
     self = python3;
   };
@@ -47,6 +53,11 @@ python3'.pkgs.buildPythonApplication {
     hash = "sha256-icf42vqYPNH1v1wEv/MpqScqMUr/qDlcGoW9kPY2R6s=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "pandas==2.2.3" "pandas" 
+  '';
+
   pythonRelaxDeps = [
     "joblib"
     "numpy"
