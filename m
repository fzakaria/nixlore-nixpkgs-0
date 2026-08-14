From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] scalafmt: rework update script
Date: Fri, 14 Aug 2026 21:13:20 +0000
Message-ID: <552790.patch.77a5f65e390f@nixpkgs.nixlore.dev>
In-Reply-To: <552790@nixpkgs.nixlore.dev>
References: <552790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552790/commits/77a5f65e390f7de89d43f712afd2228212ba7a0c
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script bumped the version in package.nix before building, so any build
failure other than the expected hash mismatch left the tree bumped and
unbuildable. It now restores the file unless the whole run succeeds.

It also refuses to downgrade, checks that the tag it got is plausible
rather than writing "null" in when the API rate-limits it, honours
$UPDATE_NIX_ATTR_PATH, keeps its logging on stderr, and supports the
`commit` updateScript feature. Moving it to writeShellApplication means
shellcheck runs over it at build time.

The attribute path is the only thing it is told: the file to rewrite comes
from meta.position and the GitHub repository from meta.changelog.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/sc/scalafmt/package.nix |   6 +-
 pkgs/by-name/sc/scalafmt/update.nix  | 123 +++++++++++++++++++++++++++
 pkgs/by-name/sc/scalafmt/update.sh   |  38 ---------
 3 files changed, 128 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/sc/scalafmt/update.nix
 delete mode 100755 pkgs/by-name/sc/scalafmt/update.sh

diff --git a/pkgs/by-name/sc/scalafmt/package.nix b/pkgs/by-name/sc/scalafmt/package.nix
index 2db0db749739..b6fe3c6174a3 100644
--- a/pkgs/by-name/sc/scalafmt/package.nix
+++ b/pkgs/by-name/sc/scalafmt/package.nix
@@ -5,6 +5,7 @@
   coursier,
   makeWrapper,
   setJavaClassPath,
+  callPackage,
   testers,
 }:
 
@@ -45,7 +46,10 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = ./update.sh;
+    updateScript = {
+      command = lib.getExe (callPackage ./update.nix { });
+      supportedFeatures = [ "commit" ];
+    };
 
     tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
   };
diff --git a/pkgs/by-name/sc/scalafmt/update.nix b/pkgs/by-name/sc/scalafmt/update.nix
new file mode 100644
index 000000000000..a05747bb6799
--- /dev/null
+++ b/pkgs/by-name/sc/scalafmt/update.nix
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
+  name = "update-scalafmt";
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
+    attr_path="''${UPDATE_NIX_ATTR_PATH:-scalafmt}"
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
diff --git a/pkgs/by-name/sc/scalafmt/update.sh b/pkgs/by-name/sc/scalafmt/update.sh
deleted file mode 100755
index 70b9496ee741..000000000000
--- a/pkgs/by-name/sc/scalafmt/update.sh
+++ /dev/null
@@ -1,38 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=./. -i bash -p curl jq gnused nix
-
-set -euo pipefail
-
-latest_version=$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
-    https://api.github.com/repos/scalameta/scalafmt/releases/latest | jq -r '.tag_name' | sed 's/^v//')
-
-current_version=$(nix-instantiate --eval -A scalafmt.version | jq -r)
-
-if [[ "$current_version" == "$latest_version" ]]; then
-    echo "Already up to date, nothing to do."
-    exit 0
-fi
-
-echo "Updating scalafmt: $current_version -> $latest_version"
-
-package_dir="$(dirname "${BASH_SOURCE[0]}")"
-package_nix="$package_dir/package.nix"
-
-sed -i "s|version = \"$current_version\"|version = \"$latest_version\"|" "$package_nix"
-
-build_output=$(nix-build -A scalafmt 2>&1) || true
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
-    echo "Unexpected: Build succeeded without hash mismatch, build output:"
-    echo "$build_output"
-    exit 1
-fi
