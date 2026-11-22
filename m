From: "Kyle Manna" <kyle@kylemanna.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ouster-sdk: Update from 1.0.1 to 2.0.0
Date: Sun, 22 Nov 2026 08:47:28 +0000
Message-ID: <591646.patch.f4f0d3e12299@nixpkgs.nixlore.dev>
In-Reply-To: <591646@nixpkgs.nixlore.dev>
References: <591646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591646/commits/f4f0d3e122998611ea067d1ea03ee9f6e4d68319
X-GitHub-Login: kylemanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Drop Pillow now that Ouster uses libpng and keep pytest-asyncio for
  the upstream test suite.
- Refresh the MCAP patch for the CLI's changed source URI handling.
- Use Apple's arch so setup.py can pass -arch when launching CMake.
- Grow SLAM timestamp history before looking up camera slots appended
  to a lidar frame set. Use zero duration when a slot has no sensor
  metadata to avoid reading beyond the configured sensors.
- Share the C++ patches with the Python build because it compiles its
  own copy of the SDK.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ou/ouster-sdk/package.nix        |  9 ++--
 .../time-correction-frame-state.patch         | 46 +++++++++++++++++++
 .../python-modules/ouster-sdk/default.nix     | 20 ++++----
 .../ouster-sdk/nix-compat.patch               |  5 --
 .../ouster-sdk/rosbags-native-mcap.patch      |  2 +-
 5 files changed, 61 insertions(+), 21 deletions(-)
 create mode 100644 pkgs/by-name/ou/ouster-sdk/time-correction-frame-state.patch

diff --git a/pkgs/by-name/ou/ouster-sdk/package.nix b/pkgs/by-name/ou/ouster-sdk/package.nix
index 2af3297d19bf..61aaeba88c13 100644
--- a/pkgs/by-name/ou/ouster-sdk/package.nix
+++ b/pkgs/by-name/ou/ouster-sdk/package.nix
@@ -35,18 +35,21 @@ in
 stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   pname = "ouster-sdk";
-  version = "1.0.1";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "ouster-lidar";
     repo = "ouster-sdk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tiytOySeS/uOzGPyFK6UjnOq5XaXWy5LK3wuEsZ/WN8=";
+    hash = "sha256-MSZgFsilOzgVkbmvaxlvxUzyRJ8J0gUyJLBCz/AtJXE=";
   };
 
   strictDeps = true;
 
-  patches = [ ./cmake-fixes.patch ];
+  patches = [
+    ./cmake-fixes.patch
+    ./time-correction-frame-state.patch
+  ];
 
   nativeBuildInputs = [
     cmake
diff --git a/pkgs/by-name/ou/ouster-sdk/time-correction-frame-state.patch b/pkgs/by-name/ou/ouster-sdk/time-correction-frame-state.patch
new file mode 100644
index 000000000000..ffa435ce7551
--- /dev/null
+++ b/pkgs/by-name/ou/ouster-sdk/time-correction-frame-state.patch
@@ -0,0 +1,46 @@
+Subject: [PATCH] Size SLAM timestamp state before processing new frame slots
+
+SLAM can interpolate a pose for a camera appended to a lidar frame set,
+as exercised by test_slam_update_writes_camera_pose. The timestamp
+vectors start with one entry per configured sensor, so the first update
+reads beyond the timestamp history for the extra camera. A later frame
+with a backwards timestamp also reads beyond the frame durations.
+
+Grow the timestamp history before its first lookup, retaining it across
+shorter frame sets. A slot without sensor metadata has no known frame
+rate, so use the same zero duration as a sensor with unknown FPS.
+
+---
+diff --git a/ouster_mapping/src/active_time_correction.cpp b/ouster_mapping/src/active_time_correction.cpp
+--- a/ouster_mapping/src/active_time_correction.cpp
++++ b/ouster_mapping/src/active_time_correction.cpp
+@@ -116,6 +116,9 @@
+ void ActiveTimeCorrection::update(FrameSet& frame_set) {
+     auto frame_ts_range = get_frame_ts_range(frame_set);
++    if (last_frame_ts_range_.size() < frame_ts_range.size()) {
++        last_frame_ts_range_.resize(frame_ts_range.size(), {-1, -1});
++    }
+
+     // Sensor sync check. fall back to packet timestamp offsets if sensors
+     // are not synchronized.
+     bool is_synced = check_sensors_synchronization(frame_ts_range);
+@@ -197,9 +200,6 @@
+     // Carry the last seen range forward across missing frames so that sensors
+     // which skip frame sets (e.g. a camera slower than the lidar) still have
+     // their next frame checked against the previous one.
+-    if (last_frame_ts_range_.size() < frame_ts_range.size()) {
+-        last_frame_ts_range_.resize(frame_ts_range.size(), {-1, -1});
+-    }
+     for (size_t idx = 0; idx < frame_ts_range.size(); ++idx) {
+         if (frame_ts_range[idx].first >= 0) {
+             last_frame_ts_range_[idx] = frame_ts_range[idx];
+@@ -289,7 +289,8 @@
+         return;  // nothing to correct
+     }
+     int64_t last_start_ts = last_frame_ts_range_[sensor_idx].first;
+-    double frame_duration = frame_durations_[sensor_idx];
++    double frame_duration =
++        sensor_idx < frame_durations_.size() ? frame_durations_[sensor_idx] : 0.0;
+     if (last_start_ts != -1 && frame_duration <= 0.0) {
+         return;  // unknown frame rate; cannot extrapolate from the last frame
+     }
diff --git a/pkgs/development/python-modules/ouster-sdk/default.nix b/pkgs/development/python-modules/ouster-sdk/default.nix
index 5f13b4fc590e..b2a55fcefdfe 100644
--- a/pkgs/development/python-modules/ouster-sdk/default.nix
+++ b/pkgs/development/python-modules/ouster-sdk/default.nix
@@ -15,7 +15,6 @@
   laspy,
   more-itertools,
   packaging,
-  pillow,
   prettytable,
   psutil,
   requests,
@@ -41,10 +40,8 @@ buildPythonPackage (finalAttrs: {
   inherit (ouster-sdk) pname version src;
   pyproject = true;
 
-  # The SDK monkey-patches rosbags' private MCAP reader and connection types.
-  # Use native MCAP support and the current writer API so we can share nixpkgs'
-  # rosbags; a private runtime version causes collisions in Python environments.
-  patches = [
+  # The Python bindings compile the SDK from this source too.
+  patches = ouster-sdk.patches ++ [
     ./nix-compat.patch
     ./rosbags-ros2-directories.patch
     ./rosbags-native-mcap.patch
@@ -58,7 +55,10 @@ buildPythonPackage (finalAttrs: {
 
   dontUseCmakeConfigure = true;
 
-  inherit (ouster-sdk) nativeBuildInputs;
+  # GNU arch rejects the -arch flag that setup.py uses to launch CMake on Darwin.
+  nativeBuildInputs =
+    lib.optional stdenv.buildPlatform.isDarwin buildPackages.darwin.system_cmds
+    ++ ouster-sdk.nativeBuildInputs;
 
   buildInputs = ouster-sdk.propagatedBuildInputs;
 
@@ -76,7 +76,6 @@ buildPythonPackage (finalAttrs: {
     more-itertools
     numpy
     packaging
-    pillow
     prettytable
     psutil
     requests
@@ -94,11 +93,8 @@ buildPythonPackage (finalAttrs: {
     "rosbags"
   ];
 
-  # These are used to build bindings and run tests, respectively.
-  pythonRemoveDeps = [
-    "nanobind"
-    "pytest-asyncio"
-  ];
+  # Nanobind is needed only to build the bindings.
+  pythonRemoveDeps = [ "nanobind" ];
 
   env = {
     VCPKG_MANIFEST_MODE = "OFF";
diff --git a/pkgs/development/python-modules/ouster-sdk/nix-compat.patch b/pkgs/development/python-modules/ouster-sdk/nix-compat.patch
index 52f9e40a76f0..ce764dca44c3 100644
--- a/pkgs/development/python-modules/ouster-sdk/nix-compat.patch
+++ b/pkgs/development/python-modules/ouster-sdk/nix-compat.patch
@@ -12,11 +12,6 @@ Stub generation imports target bindings; configuration uses build Python.
 -            self.install_deps(ext)
 +            self._cmake_path = "cmake"
              self.cmake_log(f"CMake: Extension: {ext.name} Build Dir: {ext.builddir}")
-@@ -323,3 +323,3 @@
-         if platform.system() == "Darwin":
--            run.extend(["arch", "-arch", platform.machine()])
-+            pass
-         run.extend([self._cmake_path, ext.sourcedir])
 @@ -509,3 +509,3 @@
          description='Ouster Sensor SDK',
 -        license='BSD-3-Clause AND Ouster-Freeware-EULA (See project links)',
diff --git a/pkgs/development/python-modules/ouster-sdk/rosbags-native-mcap.patch b/pkgs/development/python-modules/ouster-sdk/rosbags-native-mcap.patch
index 134c10bf2cf0..707028b9d05a 100644
--- a/pkgs/development/python-modules/ouster-sdk/rosbags-native-mcap.patch
+++ b/pkgs/development/python-modules/ouster-sdk/rosbags-native-mcap.patch
@@ -32,7 +32,7 @@ diff --git a/python/src/ouster/cli/plugins/source_bag.py b/python/src/ouster/cli
 --- a/python/src/ouster/cli/plugins/source_bag.py
 +++ b/python/src/ouster/cli/plugins/source_bag.py
 @@ -30,11 +30,11 @@
-     file = ctx.source_uri or ""
+     file = ctx.source_uri
 
      # monkeypatch AnyReader and Reader2 to support mcap directly
 -    if AnyReader.__init__ != _anybag_monkey:
