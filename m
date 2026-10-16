From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages.clang-unwrapped: work around ROCm breakage
Date: Fri, 16 Oct 2026 23:32:49 +0000
Message-ID: <575036.patch.1eac7f93eb72@nixpkgs.nixlore.dev>
In-Reply-To: <575036@nixpkgs.nixlore.dev>
References: <575036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575036/commits/1eac7f93eb727d54a94b3bfe4e8614c7602e1712
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7a7cadc180c268087155317cb671e788f91324ea fixed breakage in the Darwin
stdenv bootstrap, but it accidentally broke ROCm due to `run-clang-tidy`
not being build. Fix it by detecting the scripts and only moving them if
they exist. This also allows `set-xcode-analyzer` to be handled under
the same logic as the other scripts.
---
 .../compilers/llvm/common/clang/default.nix   | 43 +++++++++++++++----
 1 file changed, 34 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
index 8b790412390b..c2f20ca26ff3 100644
--- a/pkgs/development/compilers/llvm/common/clang/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang/default.nix
@@ -180,15 +180,40 @@ stdenv.mkDerivation (
       moveToOutput "lib/libclang-cpp.*" "$lib"
       mkdir -p $python/bin $python/share/clang/
     ''
-    + ''
-      mv $out/bin/{analyze-build,git-clang-format,hmaptool,intercept-build,run-clang-tidy,scan-build-py,scan-view} $python/bin
-      if [ -e $out/bin/set-xcode-analyzer ]; then
-        mv $out/bin/set-xcode-analyzer $python/bin
-      fi
-      mv $out/share/clang/*.py $python/share/clang
-      # Delete the Perl implementation of scan-build. It doesn’t even work when libexec is in a separate output.
-      rm -rf $out/bin/scan-build $lib/libexec
-    ''
+    + (
+      # This conditional will be dropped on staging. Doing this to fix ROCm on master without rebuilding Darwin.
+      if lib.hasSuffix "rocm" finalAttrs.version then
+        ''
+          declare -a pythonScripts=(
+            analyze-build
+            git-clang-format
+            hmaptool
+            intercept-build
+            run-clang-tidy
+            scan-build-py
+            scan-view
+            set-xcode-analyzer
+          )
+          for pythonScript in "''${pythonScripts[@]}"; do
+            if [ -e $out/bin/$pythonScript ]; then
+              mv $out/bin/$pythonScript $python/bin
+            fi
+          done
+          mv $out/share/clang/*.py $python/share/clang
+          # Delete the Perl implementation of scan-build. It doesn’t even work when libexec is in a separate output.
+          rm -rf $out/bin/scan-build $lib/libexec
+        ''
+      else
+        ''
+          mv $out/bin/{analyze-build,git-clang-format,hmaptool,intercept-build,run-clang-tidy,scan-build-py,scan-view} $python/bin
+          if [ -e $out/bin/set-xcode-analyzer ]; then
+            mv $out/bin/set-xcode-analyzer $python/bin
+          fi
+          mv $out/share/clang/*.py $python/share/clang
+          # Delete the Perl implementation of scan-build. It doesn’t even work when libexec is in a separate output.
+          rm -rf $out/bin/scan-build $lib/libexec
+        ''
+    )
     + lib.optionalString (lib.versionOlder release_version "22") ''
       rm $out/bin/c-index-test
     ''
