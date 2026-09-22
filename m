From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] swift/update.sh: add update script for Swift toolchain
Date: Tue, 22 Sep 2026 02:26:12 +0000
Message-ID: <565702.patch.3230047db307@nixpkgs.nixlore.dev>
In-Reply-To: <565702@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702/commits/3230047db3073ce48498aeb057fe4bf2cab7bf47
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/swift/README.md |  15 ++
 pkgs/development/compilers/swift/update.sh | 160 +++++++++++++++++++++
 2 files changed, 175 insertions(+)
 create mode 100644 pkgs/development/compilers/swift/README.md
 create mode 100755 pkgs/development/compilers/swift/update.sh

diff --git a/pkgs/development/compilers/swift/README.md b/pkgs/development/compilers/swift/README.md
new file mode 100644
index 000000000000..685eeb8d8819
--- /dev/null
+++ b/pkgs/development/compilers/swift/README.md
@@ -0,0 +1,15 @@
+This is the Swift package set (assembled in `pkgs/top-level/swift-packages.nix`).  It contains mainly the packages
+needed to build the Swift toolchain. See the Swift documentation for how to work with Swift in nixpkgs.
+
+# Updating the package set
+
+Run the `update.sh` script to update the package set. It will update all hashes (including SwiftPM and NPM deps hashes).
+Packages that are not toolchain packages have update scripts and should (hopefully) have PRs opened automatically by the
+update bot to update them. They try to follow semver, so minor and patch updates should be safe. Major updates may
+require patching or migration work to make work with the toolchain. We want to follow the latest version when possible.
+
+After the update script is run, your next task is updating the patches. Use `git am` to apply the patches to the tag
+to the new version and fix any conflicts that happen. If a package is used by the bootstrap compiler, and you need to
+update patches, use `patchesForVersion` if it’s not being used already to use different patches for each version.
+
+Note: You’ll have to determine the versions of swift-docc-render and swift-tools-protocols manually.
diff --git a/pkgs/development/compilers/swift/update.sh b/pkgs/development/compilers/swift/update.sh
new file mode 100755
index 000000000000..9c359ae5e2aa
--- /dev/null
+++ b/pkgs/development/compilers/swift/update.sh
@@ -0,0 +1,160 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=. -i bash -p git jq nix nix-prefetch-git nix-prefetch-github moreutils prefetch-npm-deps prefetch-swiftpm-deps swift swiftpm
+
+set -eu -o pipefail
+
+function usage() {
+    echo "Usage: update.sh <swift version> <swift-docc-render rev> <swift-tools-protocols version>" >&2
+    exit 1
+}
+
+if [[ -z "${1:-}" || -z "${2:-}" || -z "${3:-}" ]]; then
+    usage
+fi
+
+SWIFT_VERSION=$1
+SWIFT_DOCC_RENDER_REV=$2
+SWIFT_TOOLS_PROTOCOLS_VERSION=$3
+
+SCRIPT_DIR=$(dirname "$(realpath $0)")
+
+SOURCES=$SCRIPT_DIR/sources.json
+NEW_SOURCES=$SCRIPT_DIR/sources-new.json
+
+
+function get_package_path() {
+    case "$1" in
+        swift)
+            echo "$SCRIPT_DIR/by-name/sw/swiftc"
+            ;;
+        swift-package-manager)
+            echo "$SCRIPT_DIR/by-name/sw/swiftpm"
+            ;;
+        *)
+            echo "$SCRIPT_DIR/by-name/${1:0:2}/$1"
+            ;;
+    esac
+}
+
+function fetchgit() {
+    local owner=swiftlang # All Swift toolchain packages are owned by “swiftlang”.
+    local repo=$1
+    local rev=$(get_rev "$repo")
+    nix-prefetch-github --json --rev "$rev" "$owner" "$repo"
+}
+
+function get_hash() {
+    jq -r '.hash'
+}
+
+function get_rev() {
+    # If these ever get tagged following the toolchain naming convention, these special cases can be dropped.
+    case "$1" in
+        swift-docc-render)
+            echo "$SWIFT_DOCC_RENDER_REV"
+            ;;
+        swift-tools-protocols)
+            echo "$SWIFT_TOOLS_PROTOCOLS_VERSION"
+            ;;
+        *)
+            jq -r --arg pkg "$1" --arg swift_version "$SWIFT_VERSION" \
+                '.[$pkg].rev // .[$pkg].version // "swift-" + $swift_version + "-RELEASE"' "$SOURCES"
+            ;;
+    esac
+}
+
+function get_npm_hash() {
+    local package=$1
+    local path=$(get_package_path "$package")
+    local rev=$(get_rev "$package")
+
+    git_tmp=$(mktemp -d)
+    trap 'rm -rf -- "$git_tmp"' RETURN
+
+    nix-prefetch-git --builder --quiet --fetch-submodules --url "https://github.com/swiftlang/$package.git" --rev "$rev" --out "$git_tmp"
+
+    prefetch-npm-deps "$git_tmp/package-lock.json"
+}
+
+function get_swiftpm_hash() {
+    local package=$1
+    local path=$(get_package_path "$package")
+    local rev=$(get_rev "$package")
+
+    git_tmp=$(mktemp -d)
+    trap 'rm -rf -- "$git_tmp"' RETURN
+
+    nix-prefetch-git --builder --quiet --fetch-submodules --url "https://github.com/swiftlang/$package.git" --rev "$rev" --out "$git_tmp"
+
+    if [ ! -f "$git_tmp/Package.resolved" ]; then
+        pushd "$git_tmp" > /dev/null
+        swift package resolve &> /dev/null
+        cp Package.resolved "$path/Package.resolved"
+        popd > /dev/null
+    fi
+
+    prefetch-swiftpm-deps "$git_tmp/Package.resolved"
+}
+
+
+function has_npm_deps() {
+    local package=$1
+    jq -r --arg pkg "$1" '.[$pkg] | has("npmDeps")' "$SOURCES" | xargs -I '{}' test '{}' = "true"
+}
+
+function has_swiftpm_deps() {
+    jq -r --arg pkg "$1" '.[$pkg] | has("swiftpmDeps")' "$SOURCES" | xargs -I '{}' test '{}' = "true"
+}
+
+echo "Updating source.json for Swift version $SWIFT_VERSION"
+
+declare -a packages
+readarray -t packages <<< $(jq -r '. | keys | .[]' < "$SOURCES")
+
+updatedPackages="{}"
+
+for package in "${packages[@]}"; do
+    printf "%s" "  - Locking $package at $(get_rev "$package") ... "
+
+    src=$(fetchgit "$package")
+    pkg=$(jq --arg name "$package" '{$name: {"hash": .hash}}' <<< "$src")
+
+    # Some packages require specific versions, which are stored in the JSON along with the hashes.
+    case "$package" in
+        swift-docc-render)
+            pkg=$(jq --arg rev "$SWIFT_DOCC_RENDER_REV" '. * {"swift-docc-render": {"rev": $rev}}' <<< "$pkg")
+            ;;
+        swift-tools-protocols)
+            pkg=$(jq --arg version "$SWIFT_TOOLS_PROTOCOLS_VERSION" '. * {"swift-tools-protocols": {"version": $version}}' <<< "$pkg")
+            ;;
+    esac
+
+    updatedPackages=$(jq --argjson pkg "$pkg" -S '. * $pkg' <<< "$updatedPackages")
+
+    echoStr="done (hash: $(get_hash "$package" <<< "$src")"
+
+    if has_swiftpm_deps "$package"; then
+        swiftpmHash=$(get_swiftpm_hash "$package")
+        echoStr+="; swiftpmDeps hash: ${swiftpmHash-n/a}"
+        updatedPackages=$(
+            jq --arg swiftpmHash "$swiftpmHash" --arg pkg "$package" \
+              '. * {$pkg: {"swiftpmDeps": {"hash": $swiftpmHash}}}' <<< "$updatedPackages"
+        )
+    fi
+
+    if has_npm_deps "$package"; then
+        npmHash=$(get_npm_hash "$package")
+        echoStr+="; npmDeps hash: ${npmHash-n/a}"
+        updatedPackages=$(
+            jq --arg npmHash "$npmHash" --arg pkg "$package" \
+                '. * {$pkg: {"npmDeps": {"hash": $npmHash}}}' <<< "$updatedPackages"
+        )
+    fi
+
+    echoStr+=")"
+
+    echo "$echoStr"
+done
+
+echo "$updatedPackages" > "$SOURCES"
+echo "$SWIFT_VERSION" > "$SCRIPT_DIR/swift-version"
