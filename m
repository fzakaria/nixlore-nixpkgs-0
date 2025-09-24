From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-c-common: remove setup-hook
Date: Wed, 24 Sep 2025 18:27:06 +0000
Message-ID: <445856.patch.ff674e85c00c@nixpkgs.nixlore.dev>
In-Reply-To: <445856@nixpkgs.nixlore.dev>
References: <445856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445856/commits/ff674e85c00cbee4a4dd6e923007a02b52a40cbb
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/aws-c-common.section.md          | 4 ----
 doc/hooks/index.md                         | 1 -
 doc/redirects.json                         | 6 ++----
 doc/release-notes/rl-2511.section.md       | 3 +++
 pkgs/by-name/aw/aws-c-common/package.nix   | 4 ----
 pkgs/by-name/aw/aws-c-common/setup-hook.sh | 5 -----
 6 files changed, 5 insertions(+), 18 deletions(-)
 delete mode 100644 doc/hooks/aws-c-common.section.md
 delete mode 100644 pkgs/by-name/aw/aws-c-common/setup-hook.sh

diff --git a/doc/hooks/aws-c-common.section.md b/doc/hooks/aws-c-common.section.md
deleted file mode 100644
index c631f61589df..000000000000
--- a/doc/hooks/aws-c-common.section.md
+++ /dev/null
@@ -1,4 +0,0 @@
-# `aws-c-common` {#aws-c-common}
-
-This hook exposes its own [CMake](#cmake) modules by setting [`CMAKE_MODULE_PATH`](https://cmake.org/cmake/help/latest/variable/CMAKE_MODULE_PATH.html) through [the `cmakeFlags` variable](#cmake-flags)
-to the nonstandard `$out/lib/cmake` directory, as a workaround for [an upstream bug](https://github.com/awslabs/aws-c-common/issues/844).
diff --git a/doc/hooks/index.md b/doc/hooks/index.md
index cd04fd84495a..c2977de3b2c2 100644
--- a/doc/hooks/index.md
+++ b/doc/hooks/index.md
@@ -9,7 +9,6 @@ autoconf.section.md
 automake.section.md
 autopatchcil.section.md
 autopatchelf.section.md
-aws-c-common.section.md
 bmake.section.md
 breakpoint.section.md
 cernlib.section.md
diff --git a/doc/redirects.json b/doc/redirects.json
index bb9f1188f88a..cc3385796b69 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -274,7 +274,8 @@
     "index.html#sec-bower",
     "index.html#ssec-bower2nix-troubleshooting",
     "index.html#ssec-bower2nix-usage",
-    "index.html#ssec-build-bower-components"
+    "index.html#ssec-build-bower-components",
+    "index.html#aws-c-common"
   ],
   "sec-nixpkgs-release-25.11-lib": [
     "release-notes.html#sec-nixpkgs-release-25.11-lib"
@@ -2339,9 +2340,6 @@
   "setup-hook-autopatchelfhook": [
     "index.html#setup-hook-autopatchelfhook"
   ],
-  "aws-c-common": [
-    "index.html#aws-c-common"
-  ],
   "bmake-hook": [
     "index.html#bmake-hook"
   ],
diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 1d469c87dc7d..ed9aa573d6ab 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -123,6 +123,9 @@
 
 - `ansible-later` has been removed because it was discontinued by the author.
 
+- `aws-c-common` now provides a CMake config file instead of a find module. The setup-hook that appended extra `CMAKE_MODULE_PATH`
+to `cmakeFlagsArray` has been removed.
+
 - `k3s` airgap images passthru attributes have changed:
   - `imagesList` was removed
   - `airgapImages` was renamed to `airgap-images`
diff --git a/pkgs/by-name/aw/aws-c-common/package.nix b/pkgs/by-name/aw/aws-c-common/package.nix
index 33d8dd77c2c1..605b2e796448 100644
--- a/pkgs/by-name/aw/aws-c-common/package.nix
+++ b/pkgs/by-name/aw/aws-c-common/package.nix
@@ -27,10 +27,6 @@ stdenv.mkDerivation rec {
     "-DCMAKE_C_FLAGS=-fasynchronous-unwind-tables"
   ];
 
-  # aws-c-common misuses cmake modules, so we need
-  # to manually add a MODULE_PATH to its consumers
-  setupHook = ./setup-hook.sh;
-
   # Prevent the execution of tests known to be flaky.
   preCheck =
     let
diff --git a/pkgs/by-name/aw/aws-c-common/setup-hook.sh b/pkgs/by-name/aw/aws-c-common/setup-hook.sh
deleted file mode 100644
index 174933621f00..000000000000
--- a/pkgs/by-name/aw/aws-c-common/setup-hook.sh
+++ /dev/null
@@ -1,5 +0,0 @@
-addAwsCCommonModuleDir() {
-    prependToVar cmakeFlags "-DCMAKE_MODULE_PATH=@out@/lib/cmake"
-}
-
-postHooks+=(addAwsCCommonModuleDir)
