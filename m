From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/82] swiftPackages.swiftpmDepsUpdater: init
Date: Wed, 14 Oct 2026 12:58:11 +0000
Message-ID: <574002.patch.e3e1e8a7e0a7@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/e3e1e8a7e0a737289761157b36c60737eb5587e8
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an update script that can be sequenced after other update
scripts to update a package’s `swiftpmDeps`.
---
 pkgs/top-level/all-packages.nix   |  1 +
 pkgs/top-level/swift-packages.nix | 67 ++++++++++++++++++++++++++++++-
 2 files changed, 67 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 536679134fb1..9a305d2284bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4049,6 +4049,7 @@ with pkgs;
     swift-format
     swiftpm
     swiftpm2nix
+    swiftpmDepsUpdater
     ;
 
   swi-prolog-gui = swi-prolog.override { withGui = true; };
diff --git a/pkgs/top-level/swift-packages.nix b/pkgs/top-level/swift-packages.nix
index 74c5a6f275aa..41d67256dc53 100644
--- a/pkgs/top-level/swift-packages.nix
+++ b/pkgs/top-level/swift-packages.nix
@@ -63,6 +63,7 @@ in
   llvmPackages,
   makeScopeWithSplicing',
   makeSetupHook,
+  nix,
   stdenvNoCC,
   swiftPackages,
   writeShellScript,
@@ -261,9 +262,73 @@ makeScopeWithSplicing' {
     };
   f = lib.extends autoCalledPackages (
     self:
+    let
+      # Can’t be defined in `by-name` because it’s a function.
+      swiftpmDepsUpdater =
+        let
+          updateScript = writeShellScript "swiftpm-deps-updater.sh" ''
+            set -o errexit
+
+            resolve_swift_package=$1
+            source_root=$2
+
+            [[ -n "$version" ]] || version="$UPDATE_NIX_OLD_VERSION"
+            [[ -n "$attr_path" ]] || attr_path="$UPDATE_NIX_ATTR_PATH"
+
+            # The SwiftPM deps updater assumes some other updater has run and updated the version attribute.
+            new_version=$(
+              ${lib.getExe' nix "nix-instantiate"} --eval --raw --expr "with import ./. {}; lib.getVersion $attr_path"
+            )
+
+            if [ "$version" = "$new_version" ]; then
+              exit 0
+            fi
+
+            export PATH=${lib.getBin self.swift}/bin:${lib.getBin self.swiftpm}/bin:$PATH
+
+            src=$(${lib.getExe' nix "nix-instantiate"} --eval --raw -A $attr_path.src)
+            package_file=$(${lib.getExe' nix "nix-instantiate"} --eval --raw -A $attr_path.meta.position | cut -d: -f1)
+
+            if [ -n "$resolve_swift_package" ]; then
+              resolved_file=$(dirname "$package_file")/Package.resolved
+
+              scratch_dir=$(mktemp -d)
+              trap 'rm -rf -- "$scratch_dir"' EXIT
+
+              cp -r "$src/" "$scratch_dir/source/"
+              chmod -R u+w "$scratch_dir/source"
+
+              pushd "$scratch_dir/$source_root" > /dev/null
+              swift package resolve &> /dev/null
+              cp Package.resolved "$resolved_file"
+              popd > /dev/null
+              echo "done resolving" >&2
+            else
+              resolved_file=$src/Package.resolved
+            fi
+
+            deps_hash=$(${lib.getExe self.prefetch-swiftpm-deps} "$resolved_file")
+            sed -e "s|$(${lib.getExe' nix "nix-instantiate"} --eval --raw -A $attr_path.swiftpmDeps.vendorStaging.outputHash)|$deps_hash|" --in-place "$package_file"
+          '';
+        in
+        {
+          sourceRoot ? "source",
+          # Some packages do not provide `Package.resolved`. If true, one will be generated and saved next to the package.
+          resolveSwiftPackage ? false,
+        }:
+        {
+          name = "swiftpm-deps-updater";
+          command = [
+            updateScript
+            resolveSwiftPackage
+            sourceRoot
+          ];
+          supportedFeatures = [ "silent" ];
+        };
+    in
     {
       stdenv = clangStdenv;
-      inherit swift_release;
+      inherit swiftpmDepsUpdater swift_release;
     }
     // lib.optionalAttrs config.allowAliases {
       # Compatibility aliases for the old Swift packaging.
