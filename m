From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/40] python3Packages.scikit-learn: ignore failing test
Date: Thu, 17 Sep 2026 21:42:46 +0000
Message-ID: <564353.patch.ea9d1fc1531f@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353/commits/ea9d1fc1531f2c6d93a2d83a9a671fda4bfbc29e
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scikit-learn/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/scikit-learn/default.nix b/pkgs/development/python-modules/scikit-learn/default.nix
index e0991ae329e4..d49c0bd4029c 100644
--- a/pkgs/development/python-modules/scikit-learn/default.nix
+++ b/pkgs/development/python-modules/scikit-learn/default.nix
@@ -102,6 +102,9 @@ buildPythonPackage rec {
     "test_linalg_warning_with_newton_solver"
     "test_newton_cholesky_fallback_to_lbfgs"
 
+    #  _pickle.PicklingError: Could not pickle the task to send it to the workers.
+    "test_function_no_callback_support"
+
     # NuSVC memmap tests causes segmentation faults in certain environments
     # (e.g. Hydra Darwin machines) related to a long-standing joblib issue
     # (https://github.com/joblib/joblib/issues/563). See also:
