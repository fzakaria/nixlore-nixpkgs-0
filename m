From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] minimal-bootstrap.{gcc,libgcc,libstdcxx}: avoid references to src derivation
Date: Sat, 28 Nov 2026 08:30:06 +0000
Message-ID: <594495.patch.fc33698751e0@nixpkgs.nixlore.dev>
In-Reply-To: <594495@nixpkgs.nixlore.dev>
References: <594495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594495/commits/fc33698751e035215c43d7c3e4f6aad035528176
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages share a src derivation to save on unpack time and to
ensure a single source of truth for patches. Directly addressing the src
derivation's output path to invoke configure scripts caused a
reference to the src derivation to be retained in build outputs. For
better hygiene, we now use a symlink.
---
 pkgs/os-specific/linux/minimal-bootstrap/gcc/libgcc.nix    | 7 +++++--
 pkgs/os-specific/linux/minimal-bootstrap/gcc/libstdcxx.nix | 6 ++++--
 pkgs/os-specific/linux/minimal-bootstrap/gcc/ng.nix        | 5 ++++-
 3 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/libgcc.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/libgcc.nix
index 5b946a2b5b6f..e233fa674718 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/libgcc.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/libgcc.nix
@@ -66,6 +66,9 @@ bash.runCommand "${pname}-${common.version}"
     ];
   }
   ''
+    # Unpack
+    ln -s ${common.monorepoSrc} src
+
     # Configure
     mkdir -p build-${buildPlatform.config}/libiberty/
     ln -s ${libiberty}/lib/libiberty.a build-${buildPlatform.config}/libiberty/
@@ -95,7 +98,7 @@ bash.runCommand "${pname}-${common.version}"
     export OBJDUMP_FOR_TARGET=${lib.getExe' binutils "${binutilsTargetPrefix}objdump"}
 
     export CFLAGS_FOR_BUILD="-DGENERATOR_FILE=1"
-    ${common.monorepoSrc}/gcc/configure \
+    ../src/gcc/configure \
       --build=${buildPlatform.config} \
       --host=${buildPlatform.config} \
       --target=${hostPlatform.config} \
@@ -150,7 +153,7 @@ bash.runCommand "${pname}-${common.version}"
 
     export CFLAGS="-O0 ${lib.optionalString hostPlatform.isMusl "-isystem ${gcc}/lib/gcc/${hostPlatform.config}/${common.version}/include-fixed"}"
 
-    ${common.monorepoSrc}/libgcc/configure --disable-dependency-tracking \
+    ../../../src/libgcc/configure --disable-dependency-tracking \
      --prefix="$out" \
      --build=${buildPlatform.config} \
      --host=${hostPlatform.config} \
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/libstdcxx.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/libstdcxx.nix
index 7253d888d6f3..73c7bb43d58e 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/libstdcxx.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/libstdcxx.nix
@@ -66,7 +66,8 @@ bash.runCommand "${pname}-${common.version}"
   }
   ''
     # Unpack
-    pushd ${common.monorepoSrc}
+    ln -s ${common.monorepoSrc} src
+    pushd src/
 
     mkdir -p "$out/gcc" "$out/libgcc"
     cp gcc/BASE-VER gcc/DATESTAMP "$out/gcc"
@@ -115,7 +116,8 @@ bash.runCommand "${pname}-${common.version}"
     export LD="${binutilsTargetPrefix}ld"
     export NM="${binutilsTargetPrefix}nm"
     export OBJCOPY="${binutilsTargetPrefix}objcopy"
-    ${common.monorepoSrc}/libstdc++-v3/configure \
+
+    ../src/libstdc++-v3/configure \
       --build=${fakeBuildPlatform} \
       --host=${fakeHostPlatform} \
       --prefix="$out" \
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/ng.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/ng.nix
index 6957de683048..cb72b14123a5 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/ng.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/ng.nix
@@ -69,6 +69,9 @@ bash.runCommand "${pname}-${common.version}"
   }
   (
     ''
+      # Unpack
+      ln -s ${common.monorepoSrc} src
+
       # Configure
       mkdir -p build
       cd build
@@ -103,7 +106,7 @@ bash.runCommand "${pname}-${common.version}"
 
       export CFLAGS="-O1"
       export CXXFLAGS="-O1"
-      bash ${common.monorepoSrc}/configure \
+      bash ../src/configure \
         --prefix=$out \
         --build=${buildPlatform.config} \
         --host=${hostPlatform.config} \
