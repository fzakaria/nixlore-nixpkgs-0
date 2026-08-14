From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] giter8: rework update script
Date: Fri, 14 Aug 2026 21:07:19 +0000
Message-ID: <552785.patch.92152802e2b4@nixpkgs.nixlore.dev>
In-Reply-To: <552785@nixpkgs.nixlore.dev>
References: <552785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552785/commits/92152802e2b4309db99c86c52e960caa2d93e802
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applies the same rework as scalafmt, whose copy of this script it was:
package.nix is restored unless the whole run succeeds, downgrades and
implausible tags are refused, $UPDATE_NIX_ATTR_PATH is honoured, logging
goes to stderr and the `commit` updateScript feature is supported, with
shellcheck running over it at build time.

The two scripts are identical apart from the attribute path each falls
back to when run by hand.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/gi/giter8/package.nix |   6 +-
 pkgs/by-name/gi/giter8/update.nix  | 123 +++++++++++++++++++++++++++++
 pkgs/by-name/gi/giter8/update.sh   |  41 ----------
 3 files changed, 128 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/gi/giter8/update.nix
 delete mode 100755 pkgs/by-name/gi/giter8/update.sh

diff --git a/pkgs/by-name/gi/giter8/package.nix b/pkgs/by-name/gi/giter8/package.nix
index fcf5e2aa3899..5c1d7136769e 100644
--- a/pkgs/by-name/gi/giter8/package.nix
+++ b/pkgs/by-name/gi/giter8/package.nix
@@ -5,6 +5,7 @@
   coursier,
   makeWrapper,
   setJavaClassPath,
+  callPackage,
   testers,
 }:
 
@@ -47,7 +48,10 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = ./update.sh;
+    updateScript = {
+      command = lib.getExe (callPackage ./update.nix { });
+      supportedFeatures = [ "commit" ];
+    };
 
     tests.version = testers.testVersion {
       package = finalAttrs.finalPackage;
diff --git a/pkgs/by-name/gi/giter8/update.nix b/pkgs/by-name/gi/giter8/update.nix
new file mode 100644
index 000000000000..8cc9393c05f9
--- /dev/null
+++ b/pkgs/by-name/gi/giter8/update.nix
@@ -0,0 +1,123 @@
+{
+  writeShellApplication,
+  coreutils,
+  curl,
+  git,
+  gnused,
+  jq,
+  nix,
+}:
+
+writeShellApplication {
+  name = "update-giter8";
+
+  runtimeInputs = [
+    coreutils
+    curl
+    git
+    gnused
+    jq
+    nix
+  ];
+
+  text = ''
+    # stdout is reserved for the JSON expected by the `commit` updateScript
+    # feature, everything else has to go to stderr.
+    attr_path="''${UPDATE_NIX_ATTR_PATH:-giter8}"
+    nixpkgs=$(git rev-parse --show-toplevel)
+
+    eval_attr() {
+      nix-instantiate --eval --json --attr "$attr_path.$1" "$nixpkgs" | jq --raw-output .
+    }
+
+    position=$(eval_attr meta.position)
+    package_nix="''${position%:*}"
+    old_version=$(eval_attr version)
+    changelog=$(eval_attr meta.changelog)
+    repo=$(sed -n 's|^https://github.com/\([^/]*/[^/]*\)/.*|\1|p' <<< "$changelog")
+
+    if [[ -z "$repo" ]]; then
+      echo "could not read a GitHub repository out of meta.changelog: $changelog" >&2
+      exit 1
+    fi
+
+    auth=()
+    if [[ -n "''${GITHUB_TOKEN:-}" ]]; then
+      auth=(--header "Authorization: Bearer $GITHUB_TOKEN")
+    fi
+
+    release=$(curl --silent --show-error --fail "''${auth[@]}" \
+      "https://api.github.com/repos/$repo/releases/latest")
+    new_version=$(jq --raw-output '.tag_name // "" | ltrimstr("v")' <<< "$release")
+
+    # both versions end up inside Nix expressions below
+    version_pattern='^[0-9][0-9A-Za-z.+-]*$'
+
+    if [[ ! "$new_version" =~ $version_pattern ]]; then
+      echo "$repo published an implausible version: '$new_version'" >&2
+      exit 1
+    fi
+
+    if [[ ! "$old_version" =~ $version_pattern ]]; then
+      echo "$package_nix holds an implausible version: '$old_version'" >&2
+      exit 1
+    fi
+
+    order=$(nix-instantiate --eval \
+      --expr "builtins.compareVersions \"$new_version\" \"$old_version\"")
+
+    case "$order" in
+      0)
+        echo "$attr_path is already at the latest version $new_version." >&2
+        echo '[]'
+        exit 0
+        ;;
+      -1)
+        echo "refusing to downgrade $attr_path from $old_version to $new_version." >&2
+        exit 1
+        ;;
+    esac
+
+    # The dependency hash is only learnable from the failed build below, so edit
+    # first and restore on any failure.
+    backup=$(mktemp)
+    cp "$package_nix" "$backup"
+    trap 'cp "$backup" "$package_nix"; rm -f "$backup"' EXIT
+
+    sed -i "s|version = \"$old_version\"|version = \"$new_version\"|" "$package_nix"
+
+    if build_log=$(nix-build --no-out-link --attr "$attr_path" "$nixpkgs" 2>&1); then
+      echo "expected a hash mismatch for the new dependencies, but the build succeeded" >&2
+      exit 1
+    fi
+
+    new_hash=$(sed -n 's/^[[:space:]]*got:[[:space:]]*\(.*\)$/\1/p' <<< "$build_log" | head -1)
+
+    if [[ ! "$new_hash" =~ ^sha256-[A-Za-z0-9+/=]+$ ]]; then
+      echo "could not read the new dependency hash out of the build log:" >&2
+      echo "$build_log" >&2
+      exit 1
+    fi
+
+    sed -i "s|outputHash = \"[^\"]*\"|outputHash = \"$new_hash\"|" "$package_nix"
+
+    nix-build --no-out-link --attr "$attr_path" "$nixpkgs" > /dev/null
+
+    trap - EXIT
+    rm -f "$backup"
+
+    jq --null-input --compact-output \
+      --arg attrPath "$attr_path" \
+      --arg oldVersion "$old_version" \
+      --arg newVersion "$new_version" \
+      --arg file "$package_nix" \
+      --arg repo "$repo" \
+      '[ {
+        attrPath: $attrPath,
+        oldVersion: $oldVersion,
+        newVersion: $newVersion,
+        files: [ $file ],
+        commitBody: "https://github.com/\($repo)/releases/tag/v\($newVersion)"
+      } ]'
+  '';
+}
diff --git a/pkgs/by-name/gi/giter8/update.sh b/pkgs/by-name/gi/giter8/update.sh
deleted file mode 100755
index d8989e969e97..000000000000
--- a/pkgs/by-name/gi/giter8/update.sh
+++ /dev/null
@@ -1,41 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=./. -i bash -p curl jq gnused nix
-
-set -euo pipefail
-
-latest_version=$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
-    https://api.github.com/repos/foundweekends/giter8/releases/latest | jq -r '.tag_name' | sed 's/^v//')
-
-current_version=$(nix-instantiate --eval -A giter8.version | jq -r)
-
-if [[ "$current_version" == "$latest_version" ]]; then
-    echo "Already up to date, nothing to do."
-    exit 0
-fi
-
-echo "Updating giter8: $current_version -> $latest_version"
-
-package_dir="$(dirname "${BASH_SOURCE[0]}")"
-package_nix="$package_dir/package.nix"
-
-sed -i "s|version = \"$current_version\"|version = \"$latest_version\"|" "$package_nix"
-
-build_output=$(nix-build --no-out-link -A giter8 2>&1) || true
-
-if echo "$build_output" | grep -q "hash mismatch"; then
-    new_deps_hash=$(echo "$build_output" | grep "got:" | sed -n 's/.*got:[[:space:]]*\(sha256-[A-Za-z0-9+/=]*\).*/\1/p' | head -1)
-    if [[ -n "$new_deps_hash" ]]; then
-        sed -i "s|outputHash = \"sha256-[A-Za-z0-9+/=]*\"|outputHash = \"$new_deps_hash\"|" "$package_nix"
-    else
-        echo "Could not extract new hash from build output, build output:"
-        echo "$build_output"
-        exit 1
-    fi
-else
-    echo "Unexpected: build succeeded without hash mismatch, build output:"
-    echo "$build_output"
-    exit 1
-fi
-
-echo "Verifying build..."
-nix-build --no-out-link -A giter8
