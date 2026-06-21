From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] treewide: adapt update scripts to use named rusty-v8 packages
Date: Sun, 21 Jun 2026 14:24:44 +0000
Message-ID: <533935.patch.4d112d22c8ba@nixpkgs.nixlore.dev>
In-Reply-To: <533935@nixpkgs.nixlore.dev>
References: <533935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533935/commits/4d112d22c8baa42db9167a1e1bb9e23ade22fad7
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update script will automatically create a new major rusty-v8 version
if required.

Assisted-by: opencode + deepseek-v4-flash
---
 .../build-rusty-v8/create-new-version.sh      | 75 +++++++++++++++++++
 pkgs/by-name/br/brioche/update.sh             |  9 ++-
 pkgs/by-name/co/codex-acp/update.sh           |  9 ++-
 pkgs/by-name/co/codex/package.nix             |  9 +--
 pkgs/by-name/co/codex/update.sh               | 13 ++--
 pkgs/by-name/de/deno/update.sh                |  9 ++-
 pkgs/by-name/go/goose-cli/update.sh           |  9 ++-
 pkgs/by-name/sp/spacetimedb/update.sh         |  9 ++-
 8 files changed, 114 insertions(+), 28 deletions(-)
 create mode 100755 pkgs/build-support/build-rusty-v8/create-new-version.sh

diff --git a/pkgs/build-support/build-rusty-v8/create-new-version.sh b/pkgs/build-support/build-rusty-v8/create-new-version.sh
new file mode 100755
index 000000000000..337605451d24
--- /dev/null
+++ b/pkgs/build-support/build-rusty-v8/create-new-version.sh
@@ -0,0 +1,75 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update
+
+set -euo pipefail
+
+new_v8_major=""
+new_v8_version=""
+
+while [[ $# -gt 0 ]]; do
+    case "$1" in
+        --major)
+            new_v8_major="$2"
+            shift 2
+            ;;
+        --version)
+            new_v8_version="$2"
+            shift 2
+            ;;
+        *)
+            echo "Usage: $0 --major MAJOR --version VERSION" >&2
+            exit 1
+            ;;
+    esac
+done
+
+if [[ -z "$new_v8_major" || -z "$new_v8_version" ]]; then
+    echo "Usage: $0 --major MAJOR --version VERSION" >&2
+    exit 1
+fi
+
+SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
+REPO_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"
+
+# Check if rusty-v8_$new_v8_major package already exists
+if nix-instantiate --eval -A "rusty-v8_$new_v8_major" &>/dev/null 2>&1; then
+    echo "rusty-v8_$new_v8_major already exists in nixpkgs" >&2
+    exit 0
+fi
+
+echo "Creating rusty-v8_$new_v8_major package..." >&2
+
+rusty_v8_dir="$REPO_ROOT/pkgs/by-name/ru/rusty-v8_$new_v8_major"
+mkdir -p "$rusty_v8_dir"
+
+# Use distinct placeholder hashes so nix-update can tell them apart
+cat > "$rusty_v8_dir/package.nix" <<EOF
+{ buildRustyV8, fetchFromGitHub }:
+
+buildRustyV8 rec {
+  version = "0.0.0";
+  src = fetchFromGitHub {
+    owner = "denoland";
+    repo = "rusty_v8";
+    tag = "v\${version}";
+    fetchSubmodules = true;
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+  };
+  cargoHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB=";
+}
+EOF
+
+echo "Created $rusty_v8_dir/package.nix with placeholder version and fake hashes" >&2
+
+# Fill in version, src hash, and cargoHash using nix-update.
+# --override-filename is needed because nix-update traces 'version' to
+# build-rusty-v8/default.nix (where 'inherit version;' is) instead of
+# this package's file.
+echo "Running nix-update to fill in version, src hash, and cargoHash..." >&2
+package_nix="$rusty_v8_dir/package.nix"
+if ! nix-update -f "$REPO_ROOT/default.nix" "rusty-v8_$new_v8_major" --version "$new_v8_version" --override-filename "$package_nix" 2>&1; then
+    echo "Error: nix-update failed" >&2
+    exit 1
+fi
+
+echo "rusty-v8_$new_v8_major created with version $new_v8_version" >&2
diff --git a/pkgs/by-name/br/brioche/update.sh b/pkgs/by-name/br/brioche/update.sh
index d72b4a9f13d7..51347544740d 100755
--- a/pkgs/by-name/br/brioche/update.sh
+++ b/pkgs/by-name/br/brioche/update.sh
@@ -17,9 +17,12 @@ fi
 new_v8_version="$(curl -sL "https://raw.githubusercontent.com/brioche-dev/brioche/refs/tags/v$new_version/Cargo.lock" | \
   tomlq -r '.package[] | select(.name == "v8") | .version')"
 
-echo "Updating librusty_v8 to $new_v8_version"
+new_v8_major="$(echo "$new_v8_version" | cut -d. -f1)"
+echo "Updating librusty_v8 to $new_v8_version (rusty-v8_$new_v8_major)"
 
-# Update librusty_v8 via nix-update on the passthru
-nix-update brioche.librusty_v8 "--version=$new_v8_version" --override-filename pkgs/by-name/br/brioche/package.nix
+"$(dirname "${BASH_SOURCE[0]}")/../../../../pkgs/build-support/build-rusty-v8/create-new-version.sh" --major "$new_v8_major" --version "$new_v8_version"
+
+# Update rusty-v8 import in package.nix
+sed -i "s/rusty-v8_[0-9]\+/rusty-v8_$new_v8_major/g" "$(dirname "${BASH_SOURCE[0]}")/package.nix"
 
 echo "Updated brioche to $new_version with rusty-v8 $new_v8_version"
diff --git a/pkgs/by-name/co/codex-acp/update.sh b/pkgs/by-name/co/codex-acp/update.sh
index 2cac1c38054d..f662d0e21d68 100755
--- a/pkgs/by-name/co/codex-acp/update.sh
+++ b/pkgs/by-name/co/codex-acp/update.sh
@@ -22,10 +22,13 @@ cargo_lock="$(curl -sL "https://raw.githubusercontent.com/zed-industries/codex-a
 # Extract v8 version from Cargo.lock
 new_v8_version="$(echo "$cargo_lock" | tomlq -r '.package[] | select(.name == "v8") | .version')"
 
-echo "Updating librusty_v8 to $new_v8_version"
+new_v8_major="$(echo "$new_v8_version" | cut -d. -f1)"
+echo "Updating librusty_v8 to $new_v8_version (rusty-v8_$new_v8_major)"
 
-# Update librusty_v8 via nix-update on the passthru
-nix-update codex-acp.librusty_v8 "--version=$new_v8_version" --override-filename pkgs/by-name/co/codex-acp/package.nix
+"$(dirname "${BASH_SOURCE[0]}")/../../../../pkgs/build-support/build-rusty-v8/create-new-version.sh" --major "$new_v8_major" --version "$new_v8_version"
+
+# Update rusty-v8 import in package.nix
+sed -i "s/rusty-v8_[0-9]\+/rusty-v8_$new_v8_major/g" "$(dirname "${BASH_SOURCE[0]}")/package.nix"
 
 # Extract pinned openai/codex source from Cargo.lock (first match)
 codex_source="$(echo "$cargo_lock" | tomlq -r 'limit(1; .package[] | select(.source // "" | contains("github.com/openai/codex")) | .source)')"
diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 2c8cf3d8eb9a..88c16990636e 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -14,7 +14,6 @@
   livekit-libwebrtc,
   lld,
   makeBinaryWrapper,
-  nix-update-script,
   pkg-config,
   openssl,
   ripgrep,
@@ -129,13 +128,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   passthru = {
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--use-github-releases"
-        "--version-regex"
-        "^rust-v(\\d+\\.\\d+\\.\\d+)$"
-      ];
-    };
+    updateScript = ./update.sh;
     inherit librusty_v8;
   };
 
diff --git a/pkgs/by-name/co/codex/update.sh b/pkgs/by-name/co/codex/update.sh
index 74c479fc7199..940900489ae0 100755
--- a/pkgs/by-name/co/codex/update.sh
+++ b/pkgs/by-name/co/codex/update.sh
@@ -14,13 +14,16 @@ if [ "$old_version" = "$new_version" ]; then
 fi
 
 # Extract v8 version from codex's Cargo.lock
-# codex uses rust-v prefix for tags
-new_v8_version="$(curl -sL "https://raw.githubusercontent.com/openai/codex/refs/tags/rust-v$new_version/Cargo.lock" | \
+# codex uses rust-v prefix for tags and Cargo.lock is in codex-rs/
+new_v8_version="$(curl -sL "https://raw.githubusercontent.com/openai/codex/refs/tags/rust-v$new_version/codex-rs/Cargo.lock" | \
   tomlq -r '.package[] | select(.name == "v8") | .version')"
 
-echo "Updating librusty_v8 to $new_v8_version"
+new_v8_major="$(echo "$new_v8_version" | cut -d. -f1)"
+echo "Updating librusty_v8 to $new_v8_version (rusty-v8_$new_v8_major)"
 
-# Update librusty_v8 via nix-update on the passthru
-nix-update codex.librusty_v8 "--version=$new_v8_version" --override-filename pkgs/by-name/co/codex/package.nix
+"$(dirname "${BASH_SOURCE[0]}")/../../../../pkgs/build-support/build-rusty-v8/create-new-version.sh" --major "$new_v8_major" --version "$new_v8_version"
+
+# Update rusty-v8 import in package.nix
+sed -i "s/rusty-v8_[0-9]\+/rusty-v8_$new_v8_major/g" "$(dirname "${BASH_SOURCE[0]}")/package.nix"
 
 echo "Updated codex to $new_version with rusty-v8 $new_v8_version"
diff --git a/pkgs/by-name/de/deno/update.sh b/pkgs/by-name/de/deno/update.sh
index 97845924c8f6..a6c9fd6bf272 100755
--- a/pkgs/by-name/de/deno/update.sh
+++ b/pkgs/by-name/de/deno/update.sh
@@ -17,9 +17,12 @@ fi
 new_v8_version="$(curl -sL "https://raw.githubusercontent.com/denoland/deno/refs/tags/v$new_version/Cargo.lock" | \
   tomlq -r '.package[] | select(.name == "v8") | .version')"
 
-echo "Updating librusty_v8 to $new_v8_version"
+new_v8_major="$(echo "$new_v8_version" | cut -d. -f1)"
+echo "Updating librusty_v8 to $new_v8_version (rusty-v8_$new_v8_major)"
 
-# Update librusty_v8 via nix-update on the passthru
-nix-update deno.librusty_v8 "--version=$new_v8_version" --override-filename pkgs/by-name/de/deno/package.nix
+"$(dirname "${BASH_SOURCE[0]}")/../../../../pkgs/build-support/build-rusty-v8/create-new-version.sh" --major "$new_v8_major" --version "$new_v8_version"
+
+# Update rusty-v8 import in package.nix
+sed -i "s/rusty-v8_[0-9]\+/rusty-v8_$new_v8_major/g" "$(dirname "${BASH_SOURCE[0]}")/package.nix"
 
 echo "Updated deno to $new_version with rusty-v8 $new_v8_version"
diff --git a/pkgs/by-name/go/goose-cli/update.sh b/pkgs/by-name/go/goose-cli/update.sh
index 58e27f4550e5..e006cb9a9363 100755
--- a/pkgs/by-name/go/goose-cli/update.sh
+++ b/pkgs/by-name/go/goose-cli/update.sh
@@ -17,9 +17,12 @@ fi
 new_v8_version="$(curl -sL "https://raw.githubusercontent.com/block/goose/refs/tags/v$new_version/Cargo.lock" | \
   tomlq -r '.package[] | select(.name == "v8") | .version')"
 
-echo "Updating librusty_v8 to $new_v8_version"
+new_v8_major="$(echo "$new_v8_version" | cut -d. -f1)"
+echo "Updating librusty_v8 to $new_v8_version (rusty-v8_$new_v8_major)"
 
-# Update librusty_v8 via nix-update on the passthru
-nix-update goose-cli.librusty_v8 "--version=$new_v8_version" --override-filename pkgs/by-name/go/goose-cli/package.nix
+"$(dirname "${BASH_SOURCE[0]}")/../../../../pkgs/build-support/build-rusty-v8/create-new-version.sh" --major "$new_v8_major" --version "$new_v8_version"
+
+# Update rusty-v8 import in package.nix
+sed -i "s/rusty-v8_[0-9]\+/rusty-v8_$new_v8_major/g" "$(dirname "${BASH_SOURCE[0]}")/package.nix"
 
 echo "Updated goose-cli to $new_version with rusty-v8 $new_v8_version"
diff --git a/pkgs/by-name/sp/spacetimedb/update.sh b/pkgs/by-name/sp/spacetimedb/update.sh
index 62247efd654c..d7f07cdbc5fd 100755
--- a/pkgs/by-name/sp/spacetimedb/update.sh
+++ b/pkgs/by-name/sp/spacetimedb/update.sh
@@ -17,9 +17,12 @@ fi
 new_v8_version="$(curl -sL "https://raw.githubusercontent.com/clockworklabs/SpacetimeDB/refs/tags/v$new_version/Cargo.lock" | \
   tomlq -r '.package[] | select(.name == "v8") | .version')"
 
-echo "Updating librusty_v8 to $new_v8_version"
+new_v8_major="$(echo "$new_v8_version" | cut -d. -f1)"
+echo "Updating librusty_v8 to $new_v8_version (rusty-v8_$new_v8_major)"
 
-# Update librusty_v8 via nix-update on the passthru
-nix-update spacetimedb.librusty_v8 "--version=$new_v8_version" --override-filename pkgs/by-name/sp/spacetimedb/package.nix
+"$(dirname "${BASH_SOURCE[0]}")/../../../../pkgs/build-support/build-rusty-v8/create-new-version.sh" --major "$new_v8_major" --version "$new_v8_version"
+
+# Update rusty-v8 import in package.nix
+sed -i "s/rusty-v8_[0-9]\+/rusty-v8_$new_v8_major/g" "$(dirname "${BASH_SOURCE[0]}")/package.nix"
 
 echo "Updated spacetimedb to $new_version with rusty-v8 $new_v8_version"
