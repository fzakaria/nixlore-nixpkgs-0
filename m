From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] electron-source.electron_45: fix build
Date: Sun, 25 Oct 2026 17:31:33 +0000
Message-ID: <578912.patch.8df95b8f79f7@nixpkgs.nixlore.dev>
In-Reply-To: <578912@nixpkgs.nixlore.dev>
References: <578912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578912/commits/8df95b8f79f7add8593c88de6ff1fa790e8db4da
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebase patch 0001-Revert-build-stop-shipping-dummy-ANGLE-libs-in-Linux.patch
for electron 45. Remove no longer needed patch for EOL electron 42.
---
 ...p-shipping-dummy-ANGLE-libs-in-Linux.patch | 58 +++++++++++++++++++
 pkgs/development/tools/electron/common.nix    | 10 +++-
 2 files changed, 65 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/tools/electron/0002-electron-45-Revert-build-stop-shipping-dummy-ANGLE-libs-in-Linux.patch

diff --git a/pkgs/development/tools/electron/0002-electron-45-Revert-build-stop-shipping-dummy-ANGLE-libs-in-Linux.patch b/pkgs/development/tools/electron/0002-electron-45-Revert-build-stop-shipping-dummy-ANGLE-libs-in-Linux.patch
new file mode 100644
index 000000000000..66179fe036a8
--- /dev/null
+++ b/pkgs/development/tools/electron/0002-electron-45-Revert-build-stop-shipping-dummy-ANGLE-libs-in-Linux.patch
@@ -0,0 +1,58 @@
+From e624b5e2ff50227b78803d46dc1e35ebff1ee297 Mon Sep 17 00:00:00 2001
+From: Yureka <yuka@yuka.dev>
+Date: Sun, 6 Sep 2026 11:03:47 +0200
+Subject: [PATCH] Revert "build: stop shipping dummy ANGLE libs in Linux dist
+ zip (#52226)"
+
+This reverts commit b7b76b1afbfad5e1f1f777161a30a570ef7118a6.
+---
+ electron/build/zip.py                                       | 5 -----
+ electron/script/zip_manifests/dist_zip.linux.arm64.manifest | 2 ++
+ electron/script/zip_manifests/dist_zip.linux.x64.manifest   | 2 ++
+ 3 files changed, 4 insertions(+), 5 deletions(-)
+
+diff --git a/electron/build/zip.py b/electron/build/zip.py
+index 75f99e6107..65b7d36262 100644
+--- a/electron/build/zip.py
++++ b/electron/build/zip.py
+@@ -28,11 +28,6 @@ PATHS_TO_SKIP = [
+   'angledata',
+   # //electron:electron_wer ships this as <exe name>_wer.dll.
+   './crashpad_wer.dll',
+-  # Skip because ANGLE is statically linked; these are dummy stubs
+-  # that upstream generates only for Chromium bot infrastructure and nothing
+-  # loads them at runtime. See the TODO(crbug.com/514229803) in ui/gl/BUILD.gn.
+-  './libEGL',
+-  './libGLESv2',
+   # Skip because these are outputs that we don't need.
+   './libVkICD_mock_',
+   # Skip because these are outputs that we don't need.
+diff --git a/electron/script/zip_manifests/dist_zip.linux.arm64.manifest b/electron/script/zip_manifests/dist_zip.linux.arm64.manifest
+index a1ad11ffea..224d2f036d 100644
+--- a/electron/script/zip_manifests/dist_zip.linux.arm64.manifest
++++ b/electron/script/zip_manifests/dist_zip.linux.arm64.manifest
+@@ -6,6 +6,8 @@ chrome_200_percent.pak
+ chrome_crashpad_handler
+ electron
+ icudtl.dat
++libEGL.so
++libGLESv2.so
+ libffmpeg.so
+ libvk_swiftshader.so
+ libvulkan.so.1
+diff --git a/electron/script/zip_manifests/dist_zip.linux.x64.manifest b/electron/script/zip_manifests/dist_zip.linux.x64.manifest
+index a1ad11ffea..224d2f036d 100644
+--- a/electron/script/zip_manifests/dist_zip.linux.x64.manifest
++++ b/electron/script/zip_manifests/dist_zip.linux.x64.manifest
+@@ -6,6 +6,8 @@ chrome_200_percent.pak
+ chrome_crashpad_handler
+ electron
+ icudtl.dat
++libEGL.so
++libGLESv2.so
+ libffmpeg.so
+ libvk_swiftshader.so
+ libvulkan.so.1
+-- 
+2.55.0
+
diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index 29fe9e752a80..853ad01075a9 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -109,9 +109,13 @@ in
     base.patches
     ++
       # Restore fake libGLESv2.so which is patchelf'd by the chromium derivation
-      lib.optional (lib.versionAtLeast info.version "44")
-        ./0001-Revert-build-stop-shipping-dummy-ANGLE-libs-in-Linux.patch
-    ++ lib.optional (lib.versionOlder info.version "43") ./fix-electron42-glibc-2.43.patch;
+      lib.optional (
+        lib.versions.major info.version == "44"
+      ) ./0001-Revert-build-stop-shipping-dummy-ANGLE-libs-in-Linux.patch
+    ++
+      # Restore fake libGLESv2.so which is patchelf'd by the chromium derivation
+      lib.optional (lib.versionAtLeast info.version "45")
+        ./0002-electron-45-Revert-build-stop-shipping-dummy-ANGLE-libs-in-Linux.patch;
 
   postPatch = ''
     mkdir -p third_party/jdk/current/bin
