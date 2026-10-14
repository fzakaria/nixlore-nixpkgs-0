From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/82] swift/update.sh: drop swift-tools-protocols version parameter
Date: Wed, 14 Oct 2026 12:57:23 +0000
Message-ID: <574002.patch.84812c1090f5@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/84812c1090f501f43a31877bbd6416192a54c4c6
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that Swift Tools Protocols is versioned with the toolchain, it can
default to using that version instead of taking one explicitly.
---
 pkgs/development/compilers/swift/update.sh | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/swift/update.sh b/pkgs/development/compilers/swift/update.sh
index 9c359ae5e2aa..331f2effaaa3 100755
--- a/pkgs/development/compilers/swift/update.sh
+++ b/pkgs/development/compilers/swift/update.sh
@@ -4,17 +4,16 @@
 set -eu -o pipefail
 
 function usage() {
-    echo "Usage: update.sh <swift version> <swift-docc-render rev> <swift-tools-protocols version>" >&2
+    echo "Usage: update.sh <swift version> <swift-docc-render rev>" >&2
     exit 1
 }
 
-if [[ -z "${1:-}" || -z "${2:-}" || -z "${3:-}" ]]; then
+if [[ -z "${1:-}" || -z "${2:-}" ]]; then
     usage
 fi
 
 SWIFT_VERSION=$1
 SWIFT_DOCC_RENDER_REV=$2
-SWIFT_TOOLS_PROTOCOLS_VERSION=$3
 
 SCRIPT_DIR=$(dirname "$(realpath $0)")
 
@@ -53,9 +52,6 @@ function get_rev() {
         swift-docc-render)
             echo "$SWIFT_DOCC_RENDER_REV"
             ;;
-        swift-tools-protocols)
-            echo "$SWIFT_TOOLS_PROTOCOLS_VERSION"
-            ;;
         *)
             jq -r --arg pkg "$1" --arg swift_version "$SWIFT_VERSION" \
                 '.[$pkg].rev // .[$pkg].version // "swift-" + $swift_version + "-RELEASE"' "$SOURCES"
@@ -124,9 +120,6 @@ for package in "${packages[@]}"; do
         swift-docc-render)
             pkg=$(jq --arg rev "$SWIFT_DOCC_RENDER_REV" '. * {"swift-docc-render": {"rev": $rev}}' <<< "$pkg")
             ;;
-        swift-tools-protocols)
-            pkg=$(jq --arg version "$SWIFT_TOOLS_PROTOCOLS_VERSION" '. * {"swift-tools-protocols": {"version": $version}}' <<< "$pkg")
-            ;;
     esac
 
     updatedPackages=$(jq --argjson pkg "$pkg" -S '. * $pkg' <<< "$updatedPackages")
