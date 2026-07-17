From: "DuskyElf" <duskyelf.dev+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] voxtype: gate vulkan-loader on vulkanSupport, add osd-native wrappers
Date: Fri, 17 Jul 2026 09:38:06 +0000
Message-ID: <542882.patch.4fc740f622b7@nixpkgs.nixlore.dev>
In-Reply-To: <542882@nixpkgs.nixlore.dev>
References: <542882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542882/commits/4fc740f622b7b528071730cf5f08b78def1c6bf8
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Address landure review: only pull vulkan-loader into the native
OSD wrapper closure when vulkanSupport is true. Add
voxtype-vulkan-osd-native and voxtype-onnx-osd-native wrappers
for vulkan/onnx with both OSD frontends.
---
 .../vo/voxtype-onnx-osd-native/package.nix      | 13 +++++++++++++
 .../vo/voxtype-vulkan-osd-native/package.nix    | 13 +++++++++++++
 pkgs/by-name/vo/voxtype/package.nix             | 17 ++++++++++-------
 3 files changed, 36 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/by-name/vo/voxtype-onnx-osd-native/package.nix
 create mode 100644 pkgs/by-name/vo/voxtype-vulkan-osd-native/package.nix

diff --git a/pkgs/by-name/vo/voxtype-onnx-osd-native/package.nix b/pkgs/by-name/vo/voxtype-onnx-osd-native/package.nix
new file mode 100644
index 000000000000..4e9d59bb7518
--- /dev/null
+++ b/pkgs/by-name/vo/voxtype-onnx-osd-native/package.nix
@@ -0,0 +1,13 @@
+{
+  voxtype,
+  ...
+}@args:
+
+voxtype.override (
+  {
+    onnxSupport = true;
+    osdGtk4Support = true;
+    osdNativeSupport = true;
+  }
+  // removeAttrs args [ "voxtype" ]
+)
diff --git a/pkgs/by-name/vo/voxtype-vulkan-osd-native/package.nix b/pkgs/by-name/vo/voxtype-vulkan-osd-native/package.nix
new file mode 100644
index 000000000000..5ad81ecc5969
--- /dev/null
+++ b/pkgs/by-name/vo/voxtype-vulkan-osd-native/package.nix
@@ -0,0 +1,13 @@
+{
+  voxtype,
+  ...
+}@args:
+
+voxtype.override (
+  {
+    vulkanSupport = true;
+    osdGtk4Support = true;
+    osdNativeSupport = true;
+  }
+  // removeAttrs args [ "voxtype" ]
+)
diff --git a/pkgs/by-name/vo/voxtype/package.nix b/pkgs/by-name/vo/voxtype/package.nix
index 8c7067b0b184..5949467a15b7 100644
--- a/pkgs/by-name/vo/voxtype/package.nix
+++ b/pkgs/by-name/vo/voxtype/package.nix
@@ -206,16 +206,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
         --prefix LD_LIBRARY_PATH : "${lib.getLib onnxruntime}/lib"
       ''}
   ''
-  # Wrap the native on-screen display binary so it finds Wayland, Vulkan, and xkb at runtime.
-  # osdNativeSupport stays opt-in (no wrapper enables it by default); enable via override when needed.
+  # Wrap the native on-screen display binary so it finds Wayland and xkb at runtime,
+  # plus Vulkan when transcription GPU support is enabled.
+  # osdNativeSupport stays opt-in via dedicated wrappers; enable via override when needed.
   + lib.optionalString osdNativeSupport ''
     wrapProgram $out/bin/voxtype-osd-native \
       --prefix LD_LIBRARY_PATH : "${
-        lib.makeLibraryPath [
-          libxkbcommon
-          vulkan-loader
-          wayland
-        ]
+        lib.makeLibraryPath (
+          [
+            libxkbcommon
+            wayland
+          ]
+          ++ lib.optional vulkanSupport vulkan-loader
+        )
       }"
   ''
   + lib.optionalString installManPages ''
