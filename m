From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages.clang-unwrapped: make ROCm fix unconditional
Date: Sat, 17 Oct 2026 00:54:59 +0000
Message-ID: <575055.patch.01d7c51e104f@nixpkgs.nixlore.dev>
In-Reply-To: <575055@nixpkgs.nixlore.dev>
References: <575055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575055/commits/01d7c51e104f2391e61e120e8cc3bedd2f0d05c4
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can target staging since ROCm is fixed on master.

See https://github.com/NixOS/nixpkgs/pull/575036.
---
 .../compilers/llvm/common/clang/default.nix   | 54 +++++++------------
 1 file changed, 20 insertions(+), 34 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
index c2f20ca26ff3..6223f2d93d0c 100644
--- a/pkgs/development/compilers/llvm/common/clang/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang/default.nix
@@ -180,40 +180,26 @@ stdenv.mkDerivation (
       moveToOutput "lib/libclang-cpp.*" "$lib"
       mkdir -p $python/bin $python/share/clang/
     ''
-    + (
-      # This conditional will be dropped on staging. Doing this to fix ROCm on master without rebuilding Darwin.
-      if lib.hasSuffix "rocm" finalAttrs.version then
-        ''
-          declare -a pythonScripts=(
-            analyze-build
-            git-clang-format
-            hmaptool
-            intercept-build
-            run-clang-tidy
-            scan-build-py
-            scan-view
-            set-xcode-analyzer
-          )
-          for pythonScript in "''${pythonScripts[@]}"; do
-            if [ -e $out/bin/$pythonScript ]; then
-              mv $out/bin/$pythonScript $python/bin
-            fi
-          done
-          mv $out/share/clang/*.py $python/share/clang
-          # Delete the Perl implementation of scan-build. It doesn’t even work when libexec is in a separate output.
-          rm -rf $out/bin/scan-build $lib/libexec
-        ''
-      else
-        ''
-          mv $out/bin/{analyze-build,git-clang-format,hmaptool,intercept-build,run-clang-tidy,scan-build-py,scan-view} $python/bin
-          if [ -e $out/bin/set-xcode-analyzer ]; then
-            mv $out/bin/set-xcode-analyzer $python/bin
-          fi
-          mv $out/share/clang/*.py $python/share/clang
-          # Delete the Perl implementation of scan-build. It doesn’t even work when libexec is in a separate output.
-          rm -rf $out/bin/scan-build $lib/libexec
-        ''
-    )
+    + ''
+      declare -a pythonScripts=(
+        analyze-build
+        git-clang-format
+        hmaptool
+        intercept-build
+        run-clang-tidy
+        scan-build-py
+        scan-view
+        set-xcode-analyzer
+      )
+      for pythonScript in "''${pythonScripts[@]}"; do
+        if [ -e $out/bin/$pythonScript ]; then
+          mv $out/bin/$pythonScript $python/bin
+        fi
+      done
+      mv $out/share/clang/*.py $python/share/clang
+      # Delete the Perl implementation of scan-build. It doesn’t even work when libexec is in a separate output.
+      rm -rf $out/bin/scan-build $lib/libexec
+    ''
     + lib.optionalString (lib.versionOlder release_version "22") ''
       rm $out/bin/c-index-test
     ''
