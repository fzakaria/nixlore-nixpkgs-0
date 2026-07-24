From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lake: cleanup, set LEAN_NUM_THREADS to NIX_BUILD_CORES
Date: Fri, 24 Jul 2026 17:43:51 +0000
Message-ID: <545312.patch.e50fd71fce11@nixpkgs.nixlore.dev>
In-Reply-To: <545312@nixpkgs.nixlore.dev>
References: <545312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545312/commits/e50fd71fce112a18059045c99d46f79a39f48735
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/lake/default.nix | 81 ++++++++++++++++-------------
 1 file changed, 46 insertions(+), 35 deletions(-)

diff --git a/pkgs/build-support/lake/default.nix b/pkgs/build-support/lake/default.nix
index d2353fe0056a..f4baa5fae3cf 100644
--- a/pkgs/build-support/lake/default.nix
+++ b/pkgs/build-support/lake/default.nix
@@ -13,6 +13,7 @@
   gitMinimal,
   cacert,
   jq,
+  writableTmpDirAsHomeHook,
   writeText,
   stdenvNoCC,
 }:
@@ -113,48 +114,58 @@ lib.extendMkDerivation {
         lean4
         gitMinimal
         jq
+        writableTmpDirAsHomeHook
       ];
 
       propagatedBuildInputs = lib.optionals isLibrary leanDeps;
       buildInputs = lib.optionals (!isLibrary) leanDeps;
 
       configurePhase =
-        args.configurePhase or ''
-          runHook preConfigure
-
-          export HOME="$TMPDIR"
-
+        args.configurePhase or (
+          ''
+            runHook preConfigure
+          ''
           # Disable cloud caching and Reservoir lookups.
-          export LAKE_NO_CACHE=1
-          export RESERVOIR_API_URL=""
-          export LEAN_CC="${stdenv.cc}/bin/cc"
-
-          if [ -n "''${LEAN_PATH:-}" ]; then
-            echo "buildLakePackage: LEAN_PATH=$LEAN_PATH"
-          fi
-
-          ${lib.optionalString (computedLakeDeps != null) ''
-            mkdir -p .lake/packages
-            for dep in ${computedLakeDeps}/*; do
-              depName="$(basename "$dep")"
-              cp -r "$dep" ".lake/packages/$depName"
-              chmod -R u+w ".lake/packages/$depName"
-            done
-
-            # FOD deps use package-overrides.json (the on-disk mechanism).
-            # Nix-managed deps use --packages (the CLI mechanism, takes precedence).
-            jq -n --argjson pkgs "$(
-              for dep in .lake/packages/*/; do
-                [ -d "$dep" ] || continue
-                depName="$(basename "$dep")"
-                jq -n --arg name "$depName" --arg dir ".lake/packages/$depName" \
-                  '{type: "path", name: $name, inherited: false, dir: $dir}'
-              done | jq -s '.'
-            )" '{schemaVersion: "1.2.0", packages: $pkgs}' > .lake/package-overrides.json
-          ''}
-
-          runHook postConfigure
-        '';
+          + ''
+            export LAKE_NO_CACHE=1
+            export RESERVOIR_API_URL=""
+            export LEAN_CC="${stdenv.cc}/bin/cc"
+          ''
+          # `lake` has no `-j`: it schedules build jobs on Lean's task manager, which otherwise
+          # sizes itself from `hardware_concurrency()` and ignores the builder's core budget.
+          + ''
+            export LEAN_NUM_THREADS="$NIX_BUILD_CORES"
+
+            if [ -n "''${LEAN_PATH:-}" ]; then
+              echo "buildLakePackage: LEAN_PATH=$LEAN_PATH"
+            fi
+
+            ${lib.optionalString (computedLakeDeps != null) (
+              ''
+                mkdir -p .lake/packages
+                for dep in ${computedLakeDeps}/*; do
+                  depName="$(basename "$dep")"
+                  cp -r "$dep" ".lake/packages/$depName"
+                  chmod -R u+w ".lake/packages/$depName"
+                done
+              ''
+              # FOD deps use package-overrides.json (the on-disk mechanism).
+              # Nix-managed deps use --packages (the CLI mechanism, takes precedence).
+              + ''
+                jq -n --argjson pkgs "$(
+                  for dep in .lake/packages/*/; do
+                    [ -d "$dep" ] || continue
+                    depName="$(basename "$dep")"
+                    jq -n --arg name "$depName" --arg dir ".lake/packages/$depName" \
+                      '{type: "path", name: $name, inherited: false, dir: $dir}'
+                  done | jq -s '.'
+                )" '{schemaVersion: "1.2.0", packages: $pkgs}' > .lake/package-overrides.json
+              ''
+            )}
+
+            runHook postConfigure
+          ''
+        );
 
       buildPhase =
         args.buildPhase or ''
