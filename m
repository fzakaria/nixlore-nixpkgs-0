From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fittrackee: 1.3.3 -> 1.3.4
Date: Mon, 10 Aug 2026 23:19:47 +0000
Message-ID: <551300.patch.40609660edaf@nixpkgs.nixlore.dev>
In-Reply-To: <551300@nixpkgs.nixlore.dev>
References: <551300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551300/commits/40609660edafa9267283a9671d93b4bbf849d9ca
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://codeberg.org/FitTrackee/FitTrackee/releases/tag/v1.3.4
(cherry picked from commit 48a71f0ee6bc51ab87a4ccbaf616b1756478188d)
---
 ...Parametrize-compatability-with-9.1.1.patch | 34 +++++++++++++++++++
 pkgs/by-name/fi/fittrackee/package.nix        | 11 ++++--
 2 files changed, 42 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/fi/fittrackee/0001-pytest-Parametrize-compatability-with-9.1.1.patch

diff --git a/pkgs/by-name/fi/fittrackee/0001-pytest-Parametrize-compatability-with-9.1.1.patch b/pkgs/by-name/fi/fittrackee/0001-pytest-Parametrize-compatability-with-9.1.1.patch
new file mode 100644
index 000000000000..41398a234ef2
--- /dev/null
+++ b/pkgs/by-name/fi/fittrackee/0001-pytest-Parametrize-compatability-with-9.1.1.patch
@@ -0,0 +1,34 @@
+From 4fa9323aa6c029049848bf619b11fc790d9cecc2 Mon Sep 17 00:00:00 2001
+From: Chris Moultrie <tebriel@frodux.in>
+Date: Sun, 9 Aug 2026 18:08:21 -0400
+Subject: [PATCH] pytest: Parametrize compatability with 9.1.1
+
+---
+ fittrackee/tests/workouts/test_workouts_model.py | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/fittrackee/tests/workouts/test_workouts_model.py b/fittrackee/tests/workouts/test_workouts_model.py
+index 077a8a86e..ca4175a6f 100644
+--- a/fittrackee/tests/workouts/test_workouts_model.py
++++ b/fittrackee/tests/workouts/test_workouts_model.py
+@@ -1199,7 +1199,7 @@ class TestWorkoutModelForOwner(WorkoutModelTestCase):
+         )
+ 
+     @pytest.mark.parametrize(
+-        "input_args,",
++        "input_args",
+         [
+             {"light": False},
+             {"light": False, "with_equipments": True},
+@@ -1226,7 +1226,7 @@ class TestWorkoutModelForOwner(WorkoutModelTestCase):
+             equipment_bike_user_1.serialize(current_user=user_1)
+         ]
+ 
+-    @pytest.mark.parametrize("input_args,", [{}, {"light": True}])
++    @pytest.mark.parametrize("input_args", [{}, {"light": True}])
+     def test_serializer_does_not_return_equipments(
+         self,
+         app: Flask,
+-- 
+2.54.0
+
diff --git a/pkgs/by-name/fi/fittrackee/package.nix b/pkgs/by-name/fi/fittrackee/package.nix
index ed8611772707..fa77ab57082f 100644
--- a/pkgs/by-name/fi/fittrackee/package.nix
+++ b/pkgs/by-name/fi/fittrackee/package.nix
@@ -11,22 +11,27 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "fittrackee";
-  version = "1.3.3";
+  version = "1.3.4";
   pyproject = true;
 
   src = fetchFromCodeberg {
     owner = "FitTrackee";
     repo = "FitTrackee";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XWR9gg52pfg0lHoFikQ2wVhvkPCTjTTndBYqBzYPB8s=";
+    hash = "sha256-PN+YHRKvsAgTaSm4dl2t5voRxbgIo+yoieMfGEuE0oI=";
   };
 
+  patches = [
+    # https://codeberg.org/FitTrackee/FitTrackee/pulls/1205
+    ./0001-pytest-Parametrize-compatability-with-9.1.1.patch
+  ];
+
   makeCacheWritable = true;
   npmRoot = "fittrackee_client";
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-HEgof2ln+mBxM63Dv8Lc/bfx3ozoJCRYYyJOz6jh+Vs=";
+    hash = "sha256-kN/J7hIeEcnCKaramIPhoBsbBg32VgF372f9KOPi+nY=";
     sourceRoot = "${finalAttrs.src.name}/fittrackee_client";
   };
 
