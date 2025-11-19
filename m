From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] blender: 4.5.4 -> 5.0.0
Date: Wed, 19 Nov 2025 16:57:01 +0000
Message-ID: <463237.patch.f54d781bf541@nixpkgs.nixlore.dev>
In-Reply-To: <463237@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237/commits/f54d781bf541dd477cf0446d2a17577d8ebc232c
X-GitHub-Login: YongDo-Hyun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blender/fix-hip-path.patch | 25 ++++++++++++++++++++++
 pkgs/by-name/bl/blender/package.nix        | 10 +++++++--
 2 files changed, 33 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/bl/blender/fix-hip-path.patch

diff --git a/pkgs/by-name/bl/blender/fix-hip-path.patch b/pkgs/by-name/bl/blender/fix-hip-path.patch
new file mode 100644
index 000000000000..8d28dc3441fa
--- /dev/null
+++ b/pkgs/by-name/bl/blender/fix-hip-path.patch
@@ -0,0 +1,25 @@
+commit 0c7159ed66e28b4da4275cd79e01b2d0669808a3 (HEAD -> fix-hip-path-syntax-error, amarshall/fix-hip-path-syntax-error)
+Author: Andrew Marshall <andrew@johnandrewmarshall.com>
+Date:   Thu Nov 20 20:24:20 2025 -0500
+
+    Fix: Incorrect HIP load path on Linux
+    
+    Missing comma meant the following line was concatenated with this one,
+    causing the path to be
+    "/opt/rocm/hip/lib/libamdhip64.so.6libamdhip64.so.7".
+    
+    Broken in 14bd7a531feddb81a0e522b7db76288639f1ad05.
+
+diff --git a/extern/hipew/src/hipew.c b/extern/hipew/src/hipew.c
+index 3ce13ef7c32..e72ccde69ef 100644
+--- a/extern/hipew/src/hipew.c
++++ b/extern/hipew/src/hipew.c
+@@ -244,7 +244,7 @@ static int hipewHipInit(void) {
+   const char* hip_paths[] = { "libamdhip64.so",
+                             "libamdhip64.so.6",
+                             "/opt/rocm/lib/libamdhip64.so.6",
+-                            "/opt/rocm/hip/lib/libamdhip64.so.6"
++                            "/opt/rocm/hip/lib/libamdhip64.so.6",
+                             "libamdhip64.so.7",
+                             "/opt/rocm/lib/libamdhip64.so.7",
+                             "/opt/rocm/hip/lib/libamdhip64.so.7",
diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index c5ca3d1f982f..f9453a6d40e2 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -69,6 +69,7 @@
   pugixml,
   python3Packages, # must use instead of python3.pkgs, see https://github.com/NixOS/nixpkgs/issues/211340
   rocmPackages, # comes with a significantly larger closure size
+  rubberband,
   runCommand,
   shaderc,
   spaceNavSupport ? stdenv.hostPlatform.isLinux,
@@ -116,14 +117,18 @@ in
 
 stdenv'.mkDerivation (finalAttrs: {
   pname = "blender";
-  version = "4.5.4";
+  version = "5.0.0";
 
   src = fetchzip {
     name = "source";
     url = "https://download.blender.org/source/blender-${finalAttrs.version}.tar.xz";
-    hash = "sha256-/cYMCWgojkO1mqzJ4BZwbwXPuBmg66T+gzpEuLiOskY=";
+    hash = "sha256-UUHsylDmMWRcr1gGiXuYnno7D6uMjLqTYd9ak4FnZis=";
   };
 
+  patches = [
+    ./fix-hip-path.patch # https://projects.blender.org/blender/blender/pulls/150321
+  ];
+
   postPatch =
     (lib.optionalString stdenv.hostPlatform.isDarwin ''
       : > build_files/cmake/platform/platform_apple_xcode.cmake
@@ -263,6 +268,7 @@ stdenv'.mkDerivation (finalAttrs: {
     pugixml
     python3
     python3Packages.materialx
+    rubberband
     zlib
     zstd
   ]
