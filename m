From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPlatform.importCargoLock: enable strictDeps / structuredAttrs in various runCommand
Date: Sat, 17 Oct 2026 16:38:35 +0000
Message-ID: <575325.patch.096c92c2a24d@nixpkgs.nixlore.dev>
In-Reply-To: <575325@nixpkgs.nixlore.dev>
References: <575325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575325/commits/096c92c2a24d70719aded395062fab0d77968cd5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks scarier than it is due to the required nixfmt reformatting.
---
 pkgs/build-support/rust/import-cargo-lock.nix | 123 ++++++++++--------
 1 file changed, 67 insertions(+), 56 deletions(-)

diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
index 0c140d3235a7..206732840ac4 100644
--- a/pkgs/build-support/rust/import-cargo-lock.nix
+++ b/pkgs/build-support/rust/import-cargo-lock.nix
@@ -187,13 +187,18 @@ let
       let
         crateTarball = fetchCrate pkg registries.${registryIndexUrl};
       in
-      runCommand "${pkg.name}-${pkg.version}" { } ''
-        mkdir $out
-        tar xf "${crateTarball}" -C $out --strip-components=1
+      runCommand "${pkg.name}-${pkg.version}"
+        {
+          strictDeps = true;
+          __structuredAttrs = true;
+        }
+        ''
+          mkdir $out
+          tar xf "${crateTarball}" -C $out --strip-components=1
 
-        # Cargo is happy with largely empty metadata.
-        printf '{"files":{},"package":"${crateTarball.outputHash}"}' > "$out/.cargo-checksum.json"
-      ''
+          # Cargo is happy with largely empty metadata.
+          printf '{"files":{},"package":"${crateTarball.outputHash}"}' > "$out/.cargo-checksum.json"
+        ''
     else if gitParts != null then
       let
         missingHash = throw ''
@@ -224,66 +229,71 @@ let
           else
             missingHash;
       in
-      runCommand "${pkg.name}-${pkg.version}" { } ''
-        tree=${tree}
-
-        # If the target package is in a workspace, or if it's the top-level
-        # crate, we should find the crate path using `cargo metadata`.
-        # Some packages do not have a Cargo.toml at the top-level,
-        # but only in nested directories.
-        # Only check the top-level Cargo.toml, if it actually exists
-        if [[ -f $tree/Cargo.toml ]]; then
-          crateCargoTOML=$(cd "$tree" && ${cargo}/bin/cargo metadata --format-version 1 --no-deps --manifest-path $tree/Cargo.toml | \
-          ${jq}/bin/jq -r '.packages[] | select(.name == "${pkg.name}") | .manifest_path')
-        fi
-
-        # If the repository is not a workspace the package might be in a subdirectory.
-        if [[ -z $crateCargoTOML ]]; then
-          for manifest in $(find $tree -name "Cargo.toml"); do
-            echo Looking at $manifest
-            crateCargoTOML=$(cd "$(dirname "$manifest")" && ${cargo}/bin/cargo metadata --format-version 1 --no-deps --manifest-path "$manifest" | ${jq}/bin/jq -r '.packages[] | select(.name == "${pkg.name}") | .manifest_path' || :)
-            if [[ ! -z $crateCargoTOML ]]; then
-              break
-            fi
-          done
+      runCommand "${pkg.name}-${pkg.version}"
+        {
+          strictDeps = true;
+          __structuredAttrs = true;
+        }
+        ''
+          tree=${tree}
+
+          # If the target package is in a workspace, or if it's the top-level
+          # crate, we should find the crate path using `cargo metadata`.
+          # Some packages do not have a Cargo.toml at the top-level,
+          # but only in nested directories.
+          # Only check the top-level Cargo.toml, if it actually exists
+          if [[ -f $tree/Cargo.toml ]]; then
+            crateCargoTOML=$(cd "$tree" && ${cargo}/bin/cargo metadata --format-version 1 --no-deps --manifest-path $tree/Cargo.toml | \
+            ${jq}/bin/jq -r '.packages[] | select(.name == "${pkg.name}") | .manifest_path')
+          fi
 
+          # If the repository is not a workspace the package might be in a subdirectory.
           if [[ -z $crateCargoTOML ]]; then
-            >&2 echo "Cannot find path for crate '${pkg.name}-${pkg.version}' in the tree in: $tree"
-            exit 1
+            for manifest in $(find $tree -name "Cargo.toml"); do
+              echo Looking at $manifest
+              crateCargoTOML=$(cd "$(dirname "$manifest")" && ${cargo}/bin/cargo metadata --format-version 1 --no-deps --manifest-path "$manifest" | ${jq}/bin/jq -r '.packages[] | select(.name == "${pkg.name}") | .manifest_path' || :)
+              if [[ ! -z $crateCargoTOML ]]; then
+                break
+              fi
+            done
+
+            if [[ -z $crateCargoTOML ]]; then
+              >&2 echo "Cannot find path for crate '${pkg.name}-${pkg.version}' in the tree in: $tree"
+              exit 1
+            fi
           fi
-        fi
 
-        echo Found crate ${pkg.name} at $crateCargoTOML
-        tree=$(dirname $crateCargoTOML)
+          echo Found crate ${pkg.name} at $crateCargoTOML
+          tree=$(dirname $crateCargoTOML)
 
-        cp -prvL "$tree" "$out" || echo "Warning: certain files couldn't be copied!" >&2
-        chmod u+w $out
+          cp -prvL "$tree" "$out" || echo "Warning: certain files couldn't be copied!" >&2
+          chmod u+w $out
 
-        if grep -q workspace "$out/Cargo.toml"; then
-          chmod u+w "$out/Cargo.toml"
-          ${replaceWorkspaceValues} "$out/Cargo.toml" "$(cd "$tree" && ${cargo}/bin/cargo metadata --format-version 1 --no-deps --manifest-path $crateCargoTOML | ${jq}/bin/jq -r .workspace_root)/Cargo.toml"
-        fi
+          if grep -q workspace "$out/Cargo.toml"; then
+            chmod u+w "$out/Cargo.toml"
+            ${replaceWorkspaceValues} "$out/Cargo.toml" "$(cd "$tree" && ${cargo}/bin/cargo metadata --format-version 1 --no-deps --manifest-path $crateCargoTOML | ${jq}/bin/jq -r .workspace_root)/Cargo.toml"
+          fi
 
-        # Cargo is happy with empty metadata.
-        printf '{"files":{},"package":null}' > "$out/.cargo-checksum.json"
+          # Cargo is happy with empty metadata.
+          printf '{"files":{},"package":null}' > "$out/.cargo-checksum.json"
 
-        ${optionalString (gitParts ? type) ''
-          gitPartsValue=${escapeShellArg gitParts.value}
-          # starting with lockfile version v4 the git source url contains encoded query parameters
-          # our regex parser does not know how to unescape them to get the actual value, so we do it here
-          ${optionalString (lockFileVersion >= 4) ''
-            gitPartsValue=$(${getExe python3Packages.python} -c "import sys, urllib.parse; print(urllib.parse.unquote(sys.argv[1]))" "$gitPartsValue")
+          ${optionalString (gitParts ? type) ''
+            gitPartsValue=${escapeShellArg gitParts.value}
+            # starting with lockfile version v4 the git source url contains encoded query parameters
+            # our regex parser does not know how to unescape them to get the actual value, so we do it here
+            ${optionalString (lockFileVersion >= 4) ''
+              gitPartsValue=$(${getExe python3Packages.python} -c "import sys, urllib.parse; print(urllib.parse.unquote(sys.argv[1]))" "$gitPartsValue")
+            ''}
           ''}
-        ''}
 
-        # Set up configuration for the vendor directory.
-        cat > $out/.cargo-config <<EOF
-        [source."${pkg.source}"]
-        git = "${gitParts.url}"
-        ${optionalString (gitParts ? type) "${gitParts.type} = \"$gitPartsValue\""}
-        replace-with = "vendored-sources"
-        EOF
-      ''
+          # Set up configuration for the vendor directory.
+          cat > $out/.cargo-config <<EOF
+          [source."${pkg.source}"]
+          git = "${gitParts.url}"
+          ${optionalString (gitParts ? type) "${gitParts.type} = \"$gitPartsValue\""}
+          replace-with = "vendored-sources"
+          EOF
+        ''
     else
       throw "Cannot handle crate source: ${pkg.source}";
 
@@ -291,6 +301,7 @@ let
     runCommand "cargo-vendor-dir"
       (
         {
+          strictDeps = true;
           __structuredAttrs = true;
         }
         // (
