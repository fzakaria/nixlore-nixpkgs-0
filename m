From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cmake.setupHook: only install in parallel when building in parallel
Date: Sat, 21 Nov 2026 19:12:12 +0000
Message-ID: <591426.patch.d82b2339cd2e@nixpkgs.nixlore.dev>
In-Reply-To: <591426@nixpkgs.nixlore.dev>
References: <591426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591426/commits/d82b2339cd2e30f66cb6cbc488a4056aa9167459
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

69cf5181c31c enabled parallel installs only for packages that build in
parallel, but its default in this hook ignored
`enableParallelBuilding = false`, so those packages still ran
`make install -j`.

Set enableParallelInstalling to empty rather than leaving it unset when
building serially, because ninjaInstallPhase treats unset as enabled.
---
 doc/hooks/cmake.section.md          |  2 +-
 pkgs/by-name/cm/cmake/setup-hook.sh | 14 ++++++++------
 2 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/doc/hooks/cmake.section.md b/doc/hooks/cmake.section.md
index 56ee66698ffe..303987307ad6 100644
--- a/doc/hooks/cmake.section.md
+++ b/doc/hooks/cmake.section.md
@@ -9,7 +9,7 @@ Dependencies are added automatically to `CMAKE_PREFIX_PATH` so that packages are
 Some additional flags are passed in to give similar behavior to configure-based packages.
 
 By default, parallel building is enabled as CMake supports parallel building almost everywhere.
-Unless set explicitly, `enableParallelChecking` defaults to `true` when building in parallel.
+Unless set explicitly, `enableParallelInstalling` follows `enableParallelBuilding`, and `enableParallelChecking` defaults to `true` when building in parallel.
 `ctest` runs tests in parallel unless `enableParallelChecking` is `false`, even when not building in parallel.
 
 You can disable this hook’s behavior by setting `configurePhase` to a custom value, or by setting `dontUseCmakeConfigure`.
diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
index 8bb408a98de1..3cbdb4185289 100755
--- a/pkgs/by-name/cm/cmake/setup-hook.sh
+++ b/pkgs/by-name/cm/cmake/setup-hook.sh
@@ -112,17 +112,19 @@ cmakeConfigurePhase() {
     if [[ "$enableParallelBuilding" -ne 0 ]]; then
         export CMAKE_BUILD_PARALLEL_LEVEL=$NIX_BUILD_CORES
 
-        # mkDerivation only defaults this when the package sets
+        # mkDerivation only defaults these when the package sets
         # enableParallelBuilding, not when this hook does.
         if ! [[ -v enableParallelChecking ]]; then
             enableParallelChecking=1
             echo "cmake: enabled parallel checking"
         fi
-    fi
-
-    if ! [[ -v enableParallelInstalling ]]; then
-        enableParallelInstalling=1
-        echo "cmake: enabled parallel installing"
+        if ! [[ -v enableParallelInstalling ]]; then
+            enableParallelInstalling=1
+            echo "cmake: enabled parallel installing"
+        fi
+    elif ! [[ -v enableParallelInstalling ]]; then
+        # ninjaInstallPhase treats unset as enabled.
+        enableParallelInstalling=
     fi
 
     runHook postConfigure
