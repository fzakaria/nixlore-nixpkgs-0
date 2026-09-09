From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fittrackee: 1.3.4 -> 1.3.5
Date: Wed, 09 Sep 2026 19:45:39 +0000
Message-ID: <561711.patch.2c9a438918ca@nixpkgs.nixlore.dev>
In-Reply-To: <561711@nixpkgs.nixlore.dev>
References: <561711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561711/commits/2c9a438918ca64b613fd654f32f511b98650ef41
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Security Issue: GHSA-p67x-83gj-56rg
---
 ...Parametrize-compatability-with-9.1.1.patch | 34 -------------------
 pkgs/by-name/fi/fittrackee/package.nix        | 11 ++----
 2 files changed, 3 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/by-name/fi/fittrackee/0001-pytest-Parametrize-compatability-with-9.1.1.patch

diff --git a/pkgs/by-name/fi/fittrackee/0001-pytest-Parametrize-compatability-with-9.1.1.patch b/pkgs/by-name/fi/fittrackee/0001-pytest-Parametrize-compatability-with-9.1.1.patch
deleted file mode 100644
index 41398a234ef2..000000000000
--- a/pkgs/by-name/fi/fittrackee/0001-pytest-Parametrize-compatability-with-9.1.1.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-From 4fa9323aa6c029049848bf619b11fc790d9cecc2 Mon Sep 17 00:00:00 2001
-From: Chris Moultrie <tebriel@frodux.in>
-Date: Sun, 9 Aug 2026 18:08:21 -0400
-Subject: [PATCH] pytest: Parametrize compatability with 9.1.1
-
----
- fittrackee/tests/workouts/test_workouts_model.py | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/fittrackee/tests/workouts/test_workouts_model.py b/fittrackee/tests/workouts/test_workouts_model.py
-index 077a8a86e..ca4175a6f 100644
---- a/fittrackee/tests/workouts/test_workouts_model.py
-+++ b/fittrackee/tests/workouts/test_workouts_model.py
-@@ -1199,7 +1199,7 @@ class TestWorkoutModelForOwner(WorkoutModelTestCase):
-         )
- 
-     @pytest.mark.parametrize(
--        "input_args,",
-+        "input_args",
-         [
-             {"light": False},
-             {"light": False, "with_equipments": True},
-@@ -1226,7 +1226,7 @@ class TestWorkoutModelForOwner(WorkoutModelTestCase):
-             equipment_bike_user_1.serialize(current_user=user_1)
-         ]
- 
--    @pytest.mark.parametrize("input_args,", [{}, {"light": True}])
-+    @pytest.mark.parametrize("input_args", [{}, {"light": True}])
-     def test_serializer_does_not_return_equipments(
-         self,
-         app: Flask,
--- 
-2.54.0
-
diff --git a/pkgs/by-name/fi/fittrackee/package.nix b/pkgs/by-name/fi/fittrackee/package.nix
index fa77ab57082f..b955670010c1 100644
--- a/pkgs/by-name/fi/fittrackee/package.nix
+++ b/pkgs/by-name/fi/fittrackee/package.nix
@@ -11,27 +11,22 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "fittrackee";
-  version = "1.3.4";
+  version = "1.3.5";
   pyproject = true;
 
   src = fetchFromCodeberg {
     owner = "FitTrackee";
     repo = "FitTrackee";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PN+YHRKvsAgTaSm4dl2t5voRxbgIo+yoieMfGEuE0oI=";
+    hash = "sha256-IJ/Y1y94esoJtGNJBUbwQo5H0s6hGcUDCIfI1RUht1c=";
   };
 
-  patches = [
-    # https://codeberg.org/FitTrackee/FitTrackee/pulls/1205
-    ./0001-pytest-Parametrize-compatability-with-9.1.1.patch
-  ];
-
   makeCacheWritable = true;
   npmRoot = "fittrackee_client";
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-kN/J7hIeEcnCKaramIPhoBsbBg32VgF372f9KOPi+nY=";
+    hash = "sha256-zIqkJdXeQjvXW9TSKZ2Qs9YwiSdRb7HNhZB9Roauu9Y=";
     sourceRoot = "${finalAttrs.src.name}/fittrackee_client";
   };
 
