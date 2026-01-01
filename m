From: "Patrick Steinhardt" <ps@pks.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libretro.citra: fix build with GCC 15
Date: Thu, 01 Jan 2026 15:30:03 +0000
Message-ID: <475921.patch.539b5c6cb0d4@nixpkgs.nixlore.dev>
In-Reply-To: <475921@nixpkgs.nixlore.dev>
References: <475921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475921/commits/539b5c6cb0d4ff6a9d07dfdd27f59fad579fe90c
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/emulators/libretro/cores/citra.nix |  5 +++++
 .../libretro/cores/patches/citra-gcc-15.patch       | 13 +++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/applications/emulators/libretro/cores/patches/citra-gcc-15.patch

diff --git a/pkgs/applications/emulators/libretro/cores/citra.nix b/pkgs/applications/emulators/libretro/cores/citra.nix
index 4bde590895c9..b2723c025be9 100644
--- a/pkgs/applications/emulators/libretro/cores/citra.nix
+++ b/pkgs/applications/emulators/libretro/cores/citra.nix
@@ -19,6 +19,11 @@ mkLibretroCore {
     fetchSubmodules = true;
   };
 
+  patches = [
+    # Fix build with GCC 15. See https://github.com/KhronosGroup/glslang/pull/3684.
+    ./patches/citra-gcc-15.patch
+  ];
+
   makefile = "Makefile";
 
   extraBuildInputs = [
diff --git a/pkgs/applications/emulators/libretro/cores/patches/citra-gcc-15.patch b/pkgs/applications/emulators/libretro/cores/patches/citra-gcc-15.patch
new file mode 100644
index 000000000000..bb4595acb551
--- /dev/null
+++ b/pkgs/applications/emulators/libretro/cores/patches/citra-gcc-15.patch
@@ -0,0 +1,13 @@
+Submodule externals/glslang contains modified content
+diff --git a/externals/glslang/SPIRV/SpvBuilder.h b/externals/glslang/SPIRV/SpvBuilder.h
+index 02e9cf40..40efd59c 100644
+--- a/externals/glslang/SPIRV/SpvBuilder.h
++++ b/externals/glslang/SPIRV/SpvBuilder.h
+@@ -56,6 +56,7 @@ namespace spv {
+ }
+ 
+ #include <algorithm>
++#include <cstdint>
+ #include <map>
+ #include <memory>
+ #include <set>
