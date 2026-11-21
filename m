From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cmake.setupHook: enable parallel checking when building in parallel
Date: Sat, 21 Nov 2026 19:12:11 +0000
Message-ID: <591426.patch.16cc4a91021f@nixpkgs.nixlore.dev>
In-Reply-To: <591426@nixpkgs.nixlore.dev>
References: <591426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591426/commits/16cc4a91021f4656aca9e82923890f5f8e05dfb4
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mkDerivation sets enableParallelChecking only when the package sets
enableParallelBuilding (c63ca0a431a7). This hook defaults
enableParallelBuilding at build time (031138b7f02a), which mkDerivation
can't see, so `make check` runs serially. This slows down check targets
that compile tests.

ctest is unaffected: it already runs tests in parallel unless
enableParallelChecking is false.
---
 doc/hooks/cmake.section.md          | 2 ++
 pkgs/by-name/cm/cmake/setup-hook.sh | 7 +++++++
 2 files changed, 9 insertions(+)

diff --git a/doc/hooks/cmake.section.md b/doc/hooks/cmake.section.md
index afaa5b21bcf1..56ee66698ffe 100644
--- a/doc/hooks/cmake.section.md
+++ b/doc/hooks/cmake.section.md
@@ -9,6 +9,8 @@ Dependencies are added automatically to `CMAKE_PREFIX_PATH` so that packages are
 Some additional flags are passed in to give similar behavior to configure-based packages.
 
 By default, parallel building is enabled as CMake supports parallel building almost everywhere.
+Unless set explicitly, `enableParallelChecking` defaults to `true` when building in parallel.
+`ctest` runs tests in parallel unless `enableParallelChecking` is `false`, even when not building in parallel.
 
 You can disable this hook’s behavior by setting `configurePhase` to a custom value, or by setting `dontUseCmakeConfigure`.
 
diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
index 01302284eb4f..8bb408a98de1 100755
--- a/pkgs/by-name/cm/cmake/setup-hook.sh
+++ b/pkgs/by-name/cm/cmake/setup-hook.sh
@@ -111,6 +111,13 @@ cmakeConfigurePhase() {
     fi
     if [[ "$enableParallelBuilding" -ne 0 ]]; then
         export CMAKE_BUILD_PARALLEL_LEVEL=$NIX_BUILD_CORES
+
+        # mkDerivation only defaults this when the package sets
+        # enableParallelBuilding, not when this hook does.
+        if ! [[ -v enableParallelChecking ]]; then
+            enableParallelChecking=1
+            echo "cmake: enabled parallel checking"
+        fi
     fi
 
     if ! [[ -v enableParallelInstalling ]]; then
