From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/34] enableGCOVInstrumentation: move to by-name
Date: Wed, 16 Jul 2025 20:24:41 +0000
Message-ID: <425903.patch.a140e1d36564@nixpkgs.nixlore.dev>
In-Reply-To: <425903@nixpkgs.nixlore.dev>
References: <425903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425903/commits/a140e1d3656409026b8b9a1ca1f3a6e45bd47d0e
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../enable-coverage-instrumentation.sh        | 20 -------------------
 .../en/enableGCOVInstrumentation/hook.sh      | 20 +++++++++++++++++++
 .../en/enableGCOVInstrumentation/package.nix  |  1 +
 pkgs/top-level/all-packages.nix               |  4 ----
 4 files changed, 21 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/build-support/setup-hooks/enable-coverage-instrumentation.sh
 create mode 100644 pkgs/by-name/en/enableGCOVInstrumentation/hook.sh
 create mode 100644 pkgs/by-name/en/enableGCOVInstrumentation/package.nix

diff --git a/pkgs/build-support/setup-hooks/enable-coverage-instrumentation.sh b/pkgs/build-support/setup-hooks/enable-coverage-instrumentation.sh
deleted file mode 100644
index 61e9ed5705f4..000000000000
--- a/pkgs/build-support/setup-hooks/enable-coverage-instrumentation.sh
+++ /dev/null
@@ -1,20 +0,0 @@
-appendToVar postPhases cleanupBuildDir
-
-# Force GCC to build with coverage instrumentation.  Also disable
-# optimisation, since it may confuse things.
-export NIX_CFLAGS_COMPILE="${NIX_CFLAGS_COMPILE:-} -O0 --coverage"
-
-# Get rid of everything that isn't a gcno file or a C source file.
-# Also strip the `.tmp_' prefix from gcno files.  (The Linux kernel
-# creates these.)
-cleanupBuildDir() {
-    if ! [ -e $out/.build ]; then return; fi
-
-    find $out/.build/ -type f -a ! \
-        \( -name "*.c" -o -name "*.cc" -o -name "*.cpp" -o -name "*.h" -o -name "*.hh" -o -name "*.y" -o -name "*.l" -o -name "*.gcno" \) \
-        | xargs rm -f --
-
-    for i in $(find $out/.build/ -name ".tmp_*.gcno"); do
-        mv "$i" "$(echo $i | sed s/.tmp_//)"
-    done
-}
diff --git a/pkgs/by-name/en/enableGCOVInstrumentation/hook.sh b/pkgs/by-name/en/enableGCOVInstrumentation/hook.sh
new file mode 100644
index 000000000000..61e9ed5705f4
--- /dev/null
+++ b/pkgs/by-name/en/enableGCOVInstrumentation/hook.sh
@@ -0,0 +1,20 @@
+appendToVar postPhases cleanupBuildDir
+
+# Force GCC to build with coverage instrumentation.  Also disable
+# optimisation, since it may confuse things.
+export NIX_CFLAGS_COMPILE="${NIX_CFLAGS_COMPILE:-} -O0 --coverage"
+
+# Get rid of everything that isn't a gcno file or a C source file.
+# Also strip the `.tmp_' prefix from gcno files.  (The Linux kernel
+# creates these.)
+cleanupBuildDir() {
+    if ! [ -e $out/.build ]; then return; fi
+
+    find $out/.build/ -type f -a ! \
+        \( -name "*.c" -o -name "*.cc" -o -name "*.cpp" -o -name "*.h" -o -name "*.hh" -o -name "*.y" -o -name "*.l" -o -name "*.gcno" \) \
+        | xargs rm -f --
+
+    for i in $(find $out/.build/ -name ".tmp_*.gcno"); do
+        mv "$i" "$(echo $i | sed s/.tmp_//)"
+    done
+}
diff --git a/pkgs/by-name/en/enableGCOVInstrumentation/package.nix b/pkgs/by-name/en/enableGCOVInstrumentation/package.nix
new file mode 100644
index 000000000000..9ffe551e1147
--- /dev/null
+++ b/pkgs/by-name/en/enableGCOVInstrumentation/package.nix
@@ -0,0 +1 @@
+{ makeSetupHook }: makeSetupHook { name = "enable-gcov-instrumentation-hook"; } ./hook.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a6c9bf6570ca..a82c7a8a4308 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -796,10 +796,6 @@ with pkgs;
 
   writeDarwinBundle = callPackage ../build-support/make-darwin-bundle/write-darwin-bundle.nix { };
 
-  enableGCOVInstrumentation = makeSetupHook {
-    name = "enable-gcov-instrumentation-hook";
-  } ../build-support/setup-hooks/enable-coverage-instrumentation.sh;
-
   makeGCOVReport = makeSetupHook {
     name = "make-gcov-report-hook";
     propagatedBuildInputs = [
