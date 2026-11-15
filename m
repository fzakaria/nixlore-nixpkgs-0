From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGoModule: define utility functions within separate phase
Date: Sun, 15 Nov 2026 20:08:14 +0000
Message-ID: <588723.patch.7bc78d42b308@nixpkgs.nixlore.dev>
In-Reply-To: <588723@nixpkgs.nixlore.dev>
References: <588723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588723/commits/7bc78d42b308177024b98c5fdb4a2f310a17a9ee
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/go/module.nix | 115 +++++++++++++++++++------------
 1 file changed, 71 insertions(+), 44 deletions(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 3c029a3c739c..406beb612b41 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -273,6 +273,61 @@ lib.extendMkDerivation {
           ''
         );
 
+      # Both buildPhase and configurePhase use these functions. Defining
+      # it in it's own phase means they will always be available when needed,
+      # without being bound to a specific phase.
+      # (These phases run even if buildPhase is disabled)
+      # The downside is that `nix develop` users will need to run it manually.
+      preBuildPhases = lib.optionals (!(finalAttrs.dontBuild or false) || (finalAttrs.doCheck or true)) [
+        "defineFunctionsPhase"
+      ];
+
+      defineFunctionsPhase = ''
+        buildGoDir() {
+          local cmd="$1" dir="$2"
+
+          declare -a flags
+          flags+=(''${tags:+-tags=$(concatStringsSep "," tags)})
+          flags+=(''${ldflags:+-ldflags="''${ldflags[*]}"})
+          flags+=("-p" "$NIX_BUILD_CORES")
+          if (( "''${NIX_DEBUG:-0}" >= 1 )); then
+            flags+=(-x)
+          fi
+
+          if [ "$cmd" = "test" ]; then
+            flags+=(-vet=off)
+            concatTo flags checkFlags
+          fi
+
+          local OUT
+          if ! OUT="$(go $cmd "''${flags[@]}" $dir 2>&1)"; then
+            if ! echo "$OUT" | grep -qE '(no( buildable| non-test)?|build constraints exclude all) Go (source )?files'; then
+              echo "$OUT" >&2
+              return 1
+            fi
+          fi
+          if [ -n "$OUT" ]; then
+            echo "$OUT" >&2
+          fi
+          return 0
+        }
+
+        getGoDirs() {
+          local -r type="$1"
+
+          # Support structuredAttrs, they are not space separated
+          local -a subPackagesArray
+          concatTo subPackagesArray subPackages
+
+          # Outputs each element prefixed with './' if the array is not empty
+          if [[ ''${#subPackagesArray[@]} -gt 0 ]]; then
+            echo "''${subPackagesArray[*]/#/./}"
+          else
+            find . -type f -name \*$type.go -exec dirname {} \; | grep -v "/vendor/" | sort --unique | grep -v "$exclude"
+          fi
+        }
+      '';
+
       buildPhase =
         args.buildPhase or (
           lib.warnIf (builtins.elem "-buildid=" ldflags)
@@ -280,6 +335,14 @@ lib.extendMkDerivation {
             ''
               runHook preBuild
 
+              # Warn `nix develop` users they haven't properly ran defineFunctionsPhase
+              if ! declare -F getGoDirs >/dev/null; then
+                echo "getGoDirs is necessary but not defined."
+                echo "If you're using these phases from the CLI, you most likely need to execute 'runPhase defineFunctionsPhase'."
+                echo "Otherwise, this might be a bug. Consider creating an issue to report it."
+                return 1
+              fi
+
               exclude='\(/_\|examples\|Godeps\|testdata'
               if [[ -n "$excludedPackages" ]]; then
                 IFS=' ' read -r -a excludedArr <<<"''${excludedPackages[@]}"
@@ -289,50 +352,6 @@ lib.extendMkDerivation {
               fi
               exclude+='\)'
 
-              buildGoDir() {
-                local cmd="$1" dir="$2"
-
-                declare -a flags
-                flags+=(''${tags:+-tags=$(concatStringsSep "," tags)})
-                flags+=(''${ldflags:+-ldflags="''${ldflags[*]}"})
-                flags+=("-p" "$NIX_BUILD_CORES")
-                if (( "''${NIX_DEBUG:-0}" >= 1 )); then
-                  flags+=(-x)
-                fi
-
-                if [ "$cmd" = "test" ]; then
-                  flags+=(-vet=off)
-                  concatTo flags checkFlags
-                fi
-
-                local OUT
-                if ! OUT="$(go $cmd "''${flags[@]}" $dir 2>&1)"; then
-                  if ! echo "$OUT" | grep -qE '(no( buildable| non-test)?|build constraints exclude all) Go (source )?files'; then
-                    echo "$OUT" >&2
-                    return 1
-                  fi
-                fi
-                if [ -n "$OUT" ]; then
-                  echo "$OUT" >&2
-                fi
-                return 0
-              }
-
-              getGoDirs() {
-                local -r type="$1"
-
-                # Support structuredAttrs, they are not space separated
-                local -a subPackagesArray
-                concatTo subPackagesArray subPackages
-
-                # Outputs each element prefixed with './' if the array is not empty
-                if [[ ''${#subPackagesArray[@]} -gt 0 ]]; then
-                  echo "''${subPackagesArray[*]/#/./}"
-                else
-                  find . -type f -name \*$type.go -exec dirname {} \; | grep -v "/vendor/" | sort --unique | grep -v "$exclude"
-                fi
-              }
-
               if [ -z "$enableParallelBuilding" ]; then
                   export NIX_BUILD_CORES=1
               fi
@@ -372,6 +391,14 @@ lib.extendMkDerivation {
       checkPhase =
         args.checkPhase or ''
           runHook preCheck
+
+          # Warn `nix develop` users they haven't properly ran defineFunctionsPhase
+          if ! declare -F getGoDirs >/dev/null; then
+            echo "getGoDirs is necessary but not defined."
+            echo "If you're using these phases from the CLI, you most likely need to execute 'runPhase defineFunctionsPhase'."
+            return 1
+          fi
+
           # We do not set trimpath for tests, in case they reference test assets
           export GOFLAGS=''${GOFLAGS//-trimpath/}
 
