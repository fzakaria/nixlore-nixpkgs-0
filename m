From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.hypothesis: Fix CI=1 leaking into nix-shell invocations
Date: Fri, 26 Jun 2026 21:26:10 +0000
Message-ID: <535822.patch.6349d9c43b0d@nixpkgs.nixlore.dev>
In-Reply-To: <535822@nixpkgs.nixlore.dev>
References: <535822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535822/commits/6349d9c43b0dd1e8776a6320a25a6572408af503
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unitl now, when a nix-shell included `hyphothesis` `CI=1` was
accidentally set, causing weird behaviour in other Python packages,
such as in `tqdm_loggable`, which disables interactive progress bars
in that case:

https://github.com/tradingstrategy-ai/tqdm-loggable/blob/5083a123a4df17b6cb3cf3a80c0206c39eb5ec0b/tqdm_loggable/utils.py#L93-L102

The `CI=1` seems to be relevant only for running tests, so remove the
`setupHook` and move it to `preCheck`.

Assisted-by: Zoo Code + Claude Opus 4.8
---
 .../python-modules/hypothesis/default.nix     | 25 ++++++++-----------
 .../python-modules/hypothesis/setup-hook.sh   |  5 ----
 2 files changed, 11 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/development/python-modules/hypothesis/setup-hook.sh

diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
index 6b2e44c08d79..0cde4704be17 100644
--- a/pkgs/development/python-modules/hypothesis/default.nix
+++ b/pkgs/development/python-modules/hypothesis/default.nix
@@ -58,29 +58,26 @@ buildPythonPackage rec {
   inherit doCheck;
 
   # tox.ini changes how pytest runs and breaks it.
-  # Activate the CI profile (similar to setupHook below)
-  # by setting HYPOTHESIS_PROFILE [1].
+  # Activate the CI profile by setting HYPOTHESIS_PROFILE=ci [1].
+  #
+  # We also set `CI=1` here to disable Hypothesis' "Health Checks", one of which fires if the builder is "too slow".
+  # That check is disabled [2] if Hypothesis detects a CI environment, i.e. either `CI` or `TF_BUILD` is defined [3].
+  #
+  # Example error message for reference:
+  # hypothesis.errors.FailedHealthCheck: Data generation is extremely slow: Only produced 2 valid examples in 1.28 seconds (1 invalid ones and 0 exceeded maximum size). Try decreasing size of the data you're generating (with e.g. max_size or max_leaves parameters).
   #
   # [1]: https://github.com/HypothesisWorks/hypothesis/blob/hypothesis-python-6.130.9/hypothesis-python/tests/common/setup.py#L78
+  # [2]: https://github.com/HypothesisWorks/hypothesis/blob/hypothesis-python-6.130.9/hypothesis-python/src/hypothesis/_settings.py#L816-L828
+  # [3]: https://github.com/HypothesisWorks/hypothesis/blob/hypothesis-python-6.130.9/hypothesis-python/src/hypothesis/_settings.py#L756
+  # [4]: https://github.com/NixOS/nixpkgs/issues/393637
   preCheck = ''
     rm tox.ini
     export HYPOTHESIS_PROFILE=ci
+    export CI=1
   '';
 
   enabledTestPaths = [ "tests/cover" ];
 
-  # Hypothesis by default activates several "Health Checks", including one that fires if the builder is "too slow".
-  # This check is disabled [1] if Hypothesis detects a CI environment, i.e. either `CI` or `TF_BUILD` is defined [2].
-  # We set `CI=1` here using a setup hook to avoid spurious failures [3].
-  #
-  # Example error message for reference:
-  # hypothesis.errors.FailedHealthCheck: Data generation is extremely slow: Only produced 2 valid examples in 1.28 seconds (1 invalid ones and 0 exceeded maximum size). Try decreasing size of the data you're generating (with e.g. max_size or max_leaves parameters).
-  #
-  # [1]: https://github.com/HypothesisWorks/hypothesis/blob/hypothesis-python-6.130.9/hypothesis-python/src/hypothesis/_settings.py#L816-L828
-  # [2]: https://github.com/HypothesisWorks/hypothesis/blob/hypothesis-python-6.130.9/hypothesis-python/src/hypothesis/_settings.py#L756
-  # [3]: https://github.com/NixOS/nixpkgs/issues/393637
-  setupHook = ./setup-hook.sh;
-
   disabledTests = [
     # racy, fails to find a file sometimes
     "test_recreate_charmap"
diff --git a/pkgs/development/python-modules/hypothesis/setup-hook.sh b/pkgs/development/python-modules/hypothesis/setup-hook.sh
deleted file mode 100644
index 90986ac8bff9..000000000000
--- a/pkgs/development/python-modules/hypothesis/setup-hook.sh
+++ /dev/null
@@ -1,5 +0,0 @@
-hypothesisActivateProfileForCI() {
-    export CI=1
-}
-
-postHooks+=(hypothesisActivateProfileForCI)
