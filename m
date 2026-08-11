From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.librosa: 0.11.0 -> 1.0.0
Date: Tue, 11 Aug 2026 16:06:05 +0000
Message-ID: <551547.patch.f9ab6e8d3935@nixpkgs.nixlore.dev>
In-Reply-To: <551547@nixpkgs.nixlore.dev>
References: <551547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551547/commits/f9ab6e8d393588af57ac5159c22125efc9a3961f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/librosa/librosa/compare/0.11.0...1.0.0

Changelog: https://github.com/librosa/librosa/releases/tag/1.0.0
---
 .../python-modules/librosa/default.nix        | 57 +++++--------------
 .../librosa/fix-with-numba-0.62.0.patch       | 27 ---------
 2 files changed, 13 insertions(+), 71 deletions(-)
 delete mode 100644 pkgs/development/python-modules/librosa/fix-with-numba-0.62.0.patch

diff --git a/pkgs/development/python-modules/librosa/default.nix b/pkgs/development/python-modules/librosa/default.nix
index 2572205c72d5..1844f03c9a3f 100644
--- a/pkgs/development/python-modules/librosa/default.nix
+++ b/pkgs/development/python-modules/librosa/default.nix
@@ -8,7 +8,6 @@
   setuptools,
 
   # dependencies
-  audioread,
   decorator,
   joblib,
   lazy-loader,
@@ -21,12 +20,8 @@
   scipy,
   soundfile,
   soxr,
-  standard-aifc,
-  standard-sunau,
-  typing-extensions,
 
   # tests
-  ffmpeg-headless,
   packaging,
   pytest-cov-stub,
   pytest-mpl,
@@ -38,7 +33,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "librosa";
-  version = "0.11.0";
+  version = "1.0.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -47,18 +42,12 @@ buildPythonPackage (finalAttrs: {
     repo = "librosa";
     tag = finalAttrs.version;
     fetchSubmodules = true; # for test data
-    hash = "sha256-T58J/Gi3tHzelr4enbYJi1KmO46QxE5Zlhkc0+EgvRg=";
+    hash = "sha256-+RjGbnAP0rYjRe/QVwKsCUIhRZM8DzY1JnmoJvDagwM=";
   };
 
-  patches = [
-    # <https://github.com/librosa/librosa/pull/1977>
-    ./fix-with-numba-0.62.0.patch
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [
-    audioread
     decorator
     joblib
     lazy-loader
@@ -70,18 +59,14 @@ buildPythonPackage (finalAttrs: {
     scipy
     soundfile
     soxr
-    standard-aifc
-    standard-sunau
-    typing-extensions
   ];
 
-  optional-dependencies.matplotlib = [ matplotlib ];
+  optional-dependencies.display = [ matplotlib ];
 
   # check that import works, this allows to capture errors like https://github.com/librosa/librosa/issues/1160
   pythonImportsCheck = [ "librosa" ];
 
   nativeCheckInputs = [
-    ffmpeg-headless
     packaging
     pytest-cov-stub
     pytest-mpl
@@ -90,33 +75,22 @@ buildPythonPackage (finalAttrs: {
     samplerate
     writableTmpDirAsHomeHook
   ]
-  ++ finalAttrs.passthru.optional-dependencies.matplotlib;
+  ++ finalAttrs.passthru.optional-dependencies.display;
+
+  # Prevents 'Fatal Python error: Aborted' on darwin during checkPhase
+  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    export MPLBACKEND="Agg"
+  '';
 
   disabledTests = [
     # requires network access
+    "test_cite_badversion"
+    "test_cite_released"
+    "test_cite_unreleased"
     "test_example"
     "test_example_info"
     "test_load_resample"
-    "test_cite_released"
-    "test_cite_badversion"
-    "test_cite_unreleased"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # crashing the python interpreter
-    "test_unknown_time_unit"
-    "test_unknown_wavaxis"
-    "test_waveshow_unknown_wavaxis"
-    "test_waveshow_bad_maxpoints"
-    "test_waveshow_deladaptor"
-    "test_waveshow_disconnect"
-    "test_unknown_axis"
-    "test_axis_bound_warning"
-    "test_auto_aspect"
-
-    # audioread.exceptions.NoBackendError
-    "test_get_duration_audioread"
-    "test_get_samplerate_audioread"
-    "test_load_force_audioread"
+    "test_loadx"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
     # AssertionError (numerical comparison fails)
@@ -136,11 +110,6 @@ buildPythonPackage (finalAttrs: {
     "test_resample_multichannel"
   ];
 
-  disabledTestPaths = [
-    # matplotlib 3.11 exceeds tolerances for image comparison
-    "tests/test_display.py"
-  ];
-
   meta = {
     description = "Python library for audio and music analysis";
     homepage = "https://github.com/librosa/librosa";
diff --git a/pkgs/development/python-modules/librosa/fix-with-numba-0.62.0.patch b/pkgs/development/python-modules/librosa/fix-with-numba-0.62.0.patch
deleted file mode 100644
index aac5a7855f79..000000000000
--- a/pkgs/development/python-modules/librosa/fix-with-numba-0.62.0.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-From 902bcca8cfc84801cf93a6c3ca59da283072a79f Mon Sep 17 00:00:00 2001
-From: Emily <hello@emily.moe>
-Date: Wed, 27 Aug 2025 18:58:07 +0100
-Subject: [PATCH] Fix types in beat tracking code
-
-The development version of Numba 0.62.0 is unhappy about `range`
-being applied to floating point values here.
----
- librosa/beat.py | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/librosa/beat.py b/librosa/beat.py
-index 1a19005d..4ed9e945 100644
---- a/librosa/beat.py
-+++ b/librosa/beat.py
-@@ -582,7 +582,7 @@ def __beat_track_dp(localscore, frames_per_beat, tightness, backlink, cumscore):
-         # Search over all possible predecessors to find the best preceding beat
-         # NOTE: to provide time-varying tempo estimates, we replace
-         # frames_per_beat[0] by frames_per_beat[i] in this loop body.
--        for loc in range(i - np.round(frames_per_beat[tv * i] / 2), i - 2 * frames_per_beat[tv * i] - 1, - 1):
-+        for loc in range(i - round(frames_per_beat[tv * i] / 2), int(i - 2 * frames_per_beat[tv * i] - 1), - 1):
-             # Once we're searching past the start, break out
-             if loc < 0:
-                 break
--- 
-2.50.1
-
