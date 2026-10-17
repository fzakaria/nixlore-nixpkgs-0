From: "Katsumi Takeuchi" <contact@recutita.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] level-zero: find drivers in /run/opengl-driver/lib
Date: Sat, 17 Oct 2026 07:13:14 +0000
Message-ID: <575154.patch.ace6019a376d@nixpkgs.nixlore.dev>
In-Reply-To: <575154@nixpkgs.nixlore.dev>
References: <575154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575154/commits/ace6019a376d0c8d85899730fa66452fbb92df7f
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 1.26.0 the loader dlopens a known driver such as
libze_intel_gpu.so.1 only after finding the file in LD_LIBRARY_PATH,
a fixed list of directories or /etc/ld.so.conf. RUNPATH is not
consulted, so the driver directory added by addDriverRunpath is never
reached and zeInit returns ZE_RESULT_ERROR_UNINITIALIZED on NixOS
unless LD_LIBRARY_PATH is set.

Assisted-by: Claude Code with Opus 5.5 medium
---
 pkgs/by-name/le/level-zero/package.nix                |  5 +++++
 .../le/level-zero/search-run-opengl-driver.patch      | 11 +++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/le/level-zero/search-run-opengl-driver.patch

diff --git a/pkgs/by-name/le/level-zero/package.nix b/pkgs/by-name/le/level-zero/package.nix
index fe98f6e6f7d0..d186eaf45030 100644
--- a/pkgs/by-name/le/level-zero/package.nix
+++ b/pkgs/by-name/le/level-zero/package.nix
@@ -20,6 +20,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-u8q8VOuJKUCFNJ8aLR/BrVx9lU5vD+hwkHRmy77vFe8=";
   };
 
+  patches = [
+    # The loader checks for drivers in fixed directories before dlopen, ignoring RUNPATH
+    ./search-run-opengl-driver.patch
+  ];
+
   nativeBuildInputs = [
     cmake
     addDriverRunpath
diff --git a/pkgs/by-name/le/level-zero/search-run-opengl-driver.patch b/pkgs/by-name/le/level-zero/search-run-opengl-driver.patch
new file mode 100644
index 000000000000..6169867845cc
--- /dev/null
+++ b/pkgs/by-name/le/level-zero/search-run-opengl-driver.patch
@@ -0,0 +1,11 @@
+--- a/source/loader/linux/driver_discovery_lin.cpp
++++ b/source/loader/linux/driver_discovery_lin.cpp
+@@ -46,6 +46,8 @@
+     auto split = splitPaths(ldLibPath);
+     paths.insert(paths.end(), split.begin(), split.end());
+   }
++  // NixOS driver directory
++  paths.push_back("/run/opengl-driver/lib");
+ #if defined(ANDROID)
+   paths.push_back("/vendor/lib64");
+ #else
