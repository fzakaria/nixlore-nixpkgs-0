From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] swiftPackages_ng.swiftpm2nix: port to swiftpmUnpackHook
Date: Sun, 30 Aug 2026 03:43:09 +0000
Message-ID: <557896.patch.3afe5aec32df@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/3afe5aec32df5ac5e28c1b08dc7be41db4833995
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

swiftpm2nix includes everything (and a bit more, which can be ignored)
needed by `swiftpm2UnpackHook` to unpack and setup dependencies. This
allows swiftpm2nix to use the edit-based vendoring method and
automatically gain any improvements made to that hook
---
 .../by-name/sw/swiftpm2nix/package.nix        |  42 +++++++
 .../by-name/sw/swiftpm2nix/support.nix        | 109 ++++++++++++++++++
 .../by-name/sw/swiftpm2nix/swiftpm2nix.sh     |  45 ++++++++
 3 files changed, 196 insertions(+)
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swiftpm2nix/package.nix
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swiftpm2nix/support.nix
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swiftpm2nix/swiftpm2nix.sh

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swiftpm2nix/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swiftpm2nix/package.nix
new file mode 100644
index 000000000000..24d84ea51502
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swiftpm2nix/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  makeWrapper,
+  jq,
+  nurl,
+}:
+
+stdenv.mkDerivation {
+  name = "swiftpm2nix";
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    install -vD ${./swiftpm2nix.sh} $out/bin/swiftpm2nix
+    wrapProgram $out/bin/$name \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          jq
+          nurl
+        ]
+      }
+  '';
+
+  preferLocalBuild = true;
+
+  passthru = callPackage ./support.nix { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Generate a Nix expression to fetch swiftpm dependencies";
+    mainProgram = "swiftpm2nix";
+    teams = [ lib.teams.swift ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swiftpm2nix/support.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swiftpm2nix/support.nix
new file mode 100644
index 000000000000..07525e1b656a
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swiftpm2nix/support.nix
@@ -0,0 +1,109 @@
+{
+  lib,
+  fetchgit,
+  formats,
+  jq,
+  swiftpmHook,
+  swiftpmUnpackHook,
+}:
+let
+  inherit (lib)
+    concatStrings
+    listToAttrs
+    makeOverridable
+    mapAttrsToList
+    nameValuePair
+    ;
+  json = formats.json { };
+in
+rec {
+
+  # Derive a pin file from workspace state.
+  mkPinFile =
+    workspaceState:
+    assert workspaceState.version >= 5 && workspaceState.version <= 6;
+    json.generate "Package.resolved" {
+      version = 1;
+      object.pins = map (dep: {
+        package = dep.packageRef.name;
+        repositoryURL = dep.packageRef.location;
+        state = dep.state.checkoutState;
+      }) workspaceState.object.dependencies;
+    };
+
+  # Make packaging helpers from swiftpm2nix generated output.
+  helpers =
+    generated:
+    let
+      inherit (import generated) workspaceStateFile hashes;
+      workspaceState = lib.importJSON workspaceStateFile;
+      pinFile = mkPinFile workspaceState;
+    in
+    rec {
+
+      # Create fetch expressions for dependencies.
+      sources = listToAttrs (
+        map (
+          dep:
+          nameValuePair dep.subpath (fetchgit {
+            url = dep.packageRef.location;
+            rev = dep.state.checkoutState.revision;
+            sha256 = hashes.${dep.subpath};
+            fetchSubmodules = true;
+          })
+        ) workspaceState.object.dependencies
+      );
+
+      # Configure phase snippet for use in packaging.
+      configure = ''
+        swiftpmDeps=$NIX_BUILD_TOP/swiftpmDeps
+        mkdir -p "$swiftpmDeps/Packages"
+
+        # Rewrite the workspace-state.json to put the packages in edit mode. This is needed for compatibility with
+        # `swiftpmUnpackDeps`, which uses edit mode for vendoring.
+        ${lib.getExe jq} '
+            {
+                "object": {
+                    "artifacts": .object.artifacts[] // [ ],
+                    "dependencies": [ .object.dependencies[] |
+                        {
+                            "basedOn": .basedOn,
+                            "packageRef": .packageRef,
+                            "state": {
+                                "name": "edited",
+                                "path": null
+                            },
+                            "subpath": .subpath,
+                        }
+                    ],
+                    "prebuilts": [ ],
+                },
+                "version": 7
+            }
+        ' < ${workspaceStateFile} > "$swiftpmDeps/workspace-state.json"
+      ''
+      + concatStrings (
+        mapAttrsToList (name: src: ''
+          ln -s '${src}' "$swiftpmDeps/Packages/${name}"
+        '') sources
+      )
+      + ''
+        swiftpmUnpackDeps
+
+        # Helper that makes a swiftpm dependency mutable by copying the source.
+        swiftpmMakeMutable() {
+          local checkoutDir=$NIX_BUILD_TOP/$sourceRoot/.build/checkouts
+          local orig=$(readlink -f "Packages/$1")
+
+          mkdir -p "$checkoutDir"
+          cp -r "$orig" "$checkoutDir/$1"
+          chmod -R u+w "$checkoutDir/$1"
+
+          rm "Packages/$1"
+          ln -s "$checkoutDir/$1" "Packages/$1"
+        }
+      '';
+
+    };
+
+}
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swiftpm2nix/swiftpm2nix.sh b/pkgs/development/compilers/swift_ng/by-name/sw/swiftpm2nix/swiftpm2nix.sh
new file mode 100644
index 000000000000..e5525c51b200
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swiftpm2nix/swiftpm2nix.sh
@@ -0,0 +1,45 @@
+#!/usr/bin/env bash
+
+# Generates a Nix expression to fetch swiftpm dependencies, and a
+# configurePhase snippet to prepare a working directory for swift build.
+
+set -eu -o pipefail
+shopt -s lastpipe
+
+stateFile=".build/workspace-state.json"
+if [[ ! -f "$stateFile" ]]; then
+  echo >&2 "Missing $stateFile. Run 'swift package resolve' first."
+  exit 1
+fi
+
+stateVersion="$(jq .version $stateFile)"
+if [[ $stateVersion -lt 5 || $stateVersion -gt 7 ]]; then
+  echo >&2 "Unsupported $stateFile version"
+  exit 1
+fi
+
+# Iterate dependencies and prefetch.
+hashes=""
+jq -r '.object.dependencies[] | "\(.subpath) \(.packageRef.location) \(.state.checkoutState.revision)"' $stateFile \
+| while read -r name url rev; do
+  echo >&2 "-- Fetching $name"
+  hash="$(nurl "$url" "$rev" --json --submodules=true --fetcher=fetchgit | jq -r .args.hash)"
+hashes+="
+    \"$name\" = \"$hash\";"
+  echo >&2
+done
+hashes+=$'\n'"  "
+
+# Generate output.
+mkdir -p nix
+# Copy the workspace state, but clear 'artifacts'.
+jq '.object.artifacts = []' < $stateFile > nix/workspace-state.json
+# Build an expression for fetching sources, and preparing the working directory.
+cat > nix/default.nix << EOF
+# This file was generated by swiftpm2nix.
+{
+  workspaceStateFile = ./workspace-state.json;
+  hashes = {$hashes};
+}
+EOF
+echo >&2 "-- Generated ./nix"
