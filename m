From: "daspk04" <dpratyush.k@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cleanlab: skip flaky test due to deprecated numpy attribute
Date: Fri, 03 Apr 2026 17:00:12 +0000
Message-ID: <506346.patch.e306c4e16494@nixpkgs.nixlore.dev>
In-Reply-To: <506346@nixpkgs.nixlore.dev>
References: <506346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506346/commits/e306c4e16494275161df0cf09a14ed8ec54ba5a3
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cleanlab/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/cleanlab/default.nix b/pkgs/development/python-modules/cleanlab/default.nix
index 827db22fe93c..1aa78edfe2f8 100644
--- a/pkgs/development/python-modules/cleanlab/default.nix
+++ b/pkgs/development/python-modules/cleanlab/default.nix
@@ -90,6 +90,9 @@ buildPythonPackage (finalAttrs: {
     "test_duplicate_points_have_similar_scores"
     # AssertionError: assert 'Annotators [1] did not label any examples.'
     "test_label_quality_scores_multiannotator"
+    # AttributeError: module 'numpy' has no attribute 'in1d' (deprecated since numpy 2.x)
+    "test_bad_input_find_label_issues_internal"
+    "test_return_issues_ranked_by_scores"
   ]
   ++ lib.optionals (pythonAtLeast "3.12") [
     # AttributeError: 'called_once_with' is not a valid assertion.
