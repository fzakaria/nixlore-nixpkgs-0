From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fittrackee: 1.3.4 -> 1.4.0b1
Date: Tue, 25 Aug 2026 20:10:17 +0000
Message-ID: <556517.patch.5d040f911342@nixpkgs.nixlore.dev>
In-Reply-To: <556517@nixpkgs.nixlore.dev>
References: <556517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556517/commits/5d040f911342ed655a09da3f89feb3a07b934b8e
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
index fa77ab57082f..ef03337b3819 100644
--- a/pkgs/by-name/fi/fittrackee/package.nix
+++ b/pkgs/by-name/fi/fittrackee/package.nix
@@ -11,27 +11,22 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "fittrackee";
-  version = "1.3.4";
+  version = "1.4.0b1";
   pyproject = true;
 
   src = fetchFromCodeberg {
     owner = "FitTrackee";
     repo = "FitTrackee";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PN+YHRKvsAgTaSm4dl2t5voRxbgIo+yoieMfGEuE0oI=";
+    hash = "sha256-RzABlTt1LKdRsmWxxI2kC6dj6Zn2q7LjIwEKZtL+lKM=";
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
+    hash = "sha256-KE3DS4TMSunHHYEkLROnFSJHiY0EZtL3jSJ0tZTmtmI=";
     sourceRoot = "${finalAttrs.src.name}/fittrackee_client";
   };
 
