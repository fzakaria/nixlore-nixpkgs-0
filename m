From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] dotnetCorePackages.dotnet_{8..10}.vmr: expose fetch derivation in passthru.fetch-drv
Date: Sat, 19 Jul 2025 23:49:49 +0000
Message-ID: <426786.patch.a251ec0679cc@nixpkgs.nixlore.dev>
In-Reply-To: <426786@nixpkgs.nixlore.dev>
References: <426786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426786/commits/a251ec0679cca00116609c8088b1495ba0fdd240
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/stage0.nix | 54 +++++++++++---------
 pkgs/development/compilers/dotnet/stage1.nix |  2 +-
 2 files changed, 30 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/stage0.nix b/pkgs/development/compilers/dotnet/stage0.nix
index 443454b517bc..701475f82f09 100644
--- a/pkgs/development/compilers/dotnet/stage0.nix
+++ b/pkgs/development/compilers/dotnet/stage0.nix
@@ -90,8 +90,9 @@ let
             xargs -0 patchelf --add-needed libssl.so --add-rpath "${lib.makeLibraryPath [ openssl ]}"
         '';
 
-        passthru = old.passthru or { } // {
-          fetch-deps =
+        passthru =
+          old.passthru or { }
+          // (
             let
               inherit (vmr) targetRid updateScript;
               otherRids = lib.remove targetRid (
@@ -138,37 +139,40 @@ let
 
               drv = builtins.unsafeDiscardOutputDependency pkg.drvPath;
             in
-            writeShellScript "fetch-dotnet-sdk-deps" ''
-              ${nix}/bin/nix-shell --pure --run 'source /dev/stdin' "${drv}" << 'EOF'
-              set -e
+            {
+              fetch-drv = drv;
+              fetch-deps = writeShellScript "fetch-dotnet-sdk-deps" ''
+                ${nix}/bin/nix-shell --pure --run 'source /dev/stdin' "${drv}" << 'EOF'
+                set -e
 
-              tmp=$(mktemp -d)
-              trap 'rm -fr "$tmp"' EXIT
+                tmp=$(mktemp -d)
+                trap 'rm -fr "$tmp"' EXIT
 
-              HOME=$tmp/.home
-              cd "$tmp"
+                HOME=$tmp/.home
+                cd "$tmp"
 
-              phases="''${prePhases[*]:-} unpackPhase patchPhase ''${preConfigurePhases[*]:-} \
-                configurePhase ''${preBuildPhases[*]:-} buildPhase checkPhase" \
-                genericBuild
+                phases="''${prePhases[*]:-} unpackPhase patchPhase ''${preConfigurePhases[*]:-} \
+                  configurePhase ''${preBuildPhases[*]:-} buildPhase checkPhase" \
+                  genericBuild
 
-              # intentionally after calling stdenv
-              set -Eeuo pipefail
-              shopt -s nullglob
+                # intentionally after calling stdenv
+                set -Eeuo pipefail
+                shopt -s nullglob
 
-              depsFiles=(./src/*/deps.json)
+                depsFiles=(./src/*/deps.json)
 
-              combined=$(nix-build ${toString ./combine-deps.nix} \
-                --arg list "[ ''${depsFiles[*]} ]" \
-                --argstr baseRid ${targetRid} \
-                --arg otherRids '${lib.generators.toPretty { multiline = false; } otherRids}')
+                combined=$(nix-build ${toString ./combine-deps.nix} \
+                  --arg list "[ ''${depsFiles[*]} ]" \
+                  --argstr baseRid ${targetRid} \
+                  --arg otherRids '${lib.generators.toPretty { multiline = false; } otherRids}')
 
-              jq . "$combined" > deps.json
+                jq . "$combined" > deps.json
 
-              mv deps.json "${toString prebuiltPackages.sourceFile}"
-              EOF
-            '';
-        };
+                mv deps.json "${toString prebuiltPackages.sourceFile}"
+                EOF
+              '';
+            }
+          );
       });
 in
 mkPackages { inherit baseName vmr; }
diff --git a/pkgs/development/compilers/dotnet/stage1.nix b/pkgs/development/compilers/dotnet/stage1.nix
index 6954fc6ca8c1..056159ff4c4e 100644
--- a/pkgs/development/compilers/dotnet/stage1.nix
+++ b/pkgs/development/compilers/dotnet/stage1.nix
@@ -28,7 +28,7 @@ let
     }).overrideAttrs
       (old: {
         passthru = old.passthru or { } // {
-          inherit (stage0.vmr) fetch-deps;
+          inherit (stage0.vmr) fetch-drv fetch-deps;
         };
       });
 
