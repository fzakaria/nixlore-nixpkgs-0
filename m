From: "Samuel Meenzen" <samuel@meenzen.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zammad: fix update script
Date: Mon, 07 Dec 2026 21:10:02 +0000
Message-ID: <598932.patch.9526dcd456b2@nixpkgs.nixlore.dev>
In-Reply-To: <598932@nixpkgs.nixlore.dev>
References: <598932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598932/commits/9526dcd456b21d74074f0dab31903d88bb0db9fb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 8b59f5db46a8a2b5504bfaa5e09570693fbeab46)
---
 pkgs/by-name/za/zammad/update.nix | 10 ++++-
 pkgs/by-name/za/zammad/update.sh  | 73 +++++++++++++++++--------------
 2 files changed, 48 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/za/zammad/update.nix b/pkgs/by-name/za/zammad/update.nix
index df5f16e1997e..f65e0a8b3d67 100644
--- a/pkgs/by-name/za/zammad/update.nix
+++ b/pkgs/by-name/za/zammad/update.nix
@@ -7,7 +7,10 @@
   xidel,
   jq,
   nix-prefetch-github,
-  yarn,
+  curl,
+  gnutar,
+  gzip,
+  nixfmt,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -27,7 +30,10 @@ stdenvNoCC.mkDerivation rec {
     xidel
     jq
     nix-prefetch-github
-    yarn
+    curl
+    gnutar
+    gzip
+    nixfmt
   ];
 
   meta = {
diff --git a/pkgs/by-name/za/zammad/update.sh b/pkgs/by-name/za/zammad/update.sh
index bedfcd1fcca4..b1ba3ea78418 100755
--- a/pkgs/by-name/za/zammad/update.sh
+++ b/pkgs/by-name/za/zammad/update.sh
@@ -2,59 +2,66 @@
 
 set -euo pipefail
 
-if [ "$#" -gt 2 ] || [[ "$1" == -* ]]; then
+if [ "$#" -gt 2 ] || [[ "${1:-}" == -* ]]; then
   echo "Regenerates packaging data for the zammad packages."
   echo "Usage: $0 [package name] [zammad directory in nixpkgs]"
   exit 1
 fi
 
-VERSION=$(xidel -s https://ftp.zammad.com/ --extract "//a" | grep -E "zammad-[0-9.]*.tar.gz" | sort --version-sort | tail -n 1 | sed -e 's/zammad-//' -e 's/.tar.gz//')
-TARGET_DIR="$2"
-WORK_DIR=$(mktemp -d)
-SOURCE_DIR=$WORK_DIR/zammad-$VERSION
-
-pushd $TARGET_DIR
+ATTR="${1:-${UPDATE_NIX_ATTR_PATH:-zammad}}"
+TARGET_DIR="$(realpath "${2:-$(dirname "${BASH_SOURCE[0]}")}")"
+NIXPKGS_DIR="$PWD"
 
-rm -rf \
-    ./source.json \
-    ./gemset.nix \
-    ./yarn.lock \
-    ./yarn.nix
+OLD_VERSION=$(nix-instantiate --eval --raw -A "$ATTR.version")
+VERSION=$(xidel -s https://ftp.zammad.com/ --extract "//a" | grep -E "^zammad-[0-9.]+\.tar\.gz$" | sed -e 's/^zammad-//' -e 's/\.tar\.gz$//' | sort --version-sort | tail -n 1)
 
+if [[ -z "$VERSION" ]]; then
+  echo "Could not determine the latest zammad version."
+  exit 1
+fi
 
-# Check that working directory was created.
-if [[ ! "$WORK_DIR" || ! -d "$WORK_DIR" ]]; then
-    echo "Could not create temporary directory."
-    exit 1
+if [[ "$VERSION" == "$OLD_VERSION" ]]; then
+  echo "zammad is already up to date ($VERSION)."
+  exit 0
 fi
 
+echo ":: Updating zammad $OLD_VERSION -> $VERSION"
+
+WORK_DIR=$(mktemp -d)
+SOURCE_DIR="$WORK_DIR/zammad-$VERSION"
+
 # Delete the working directory on exit.
 function cleanup {
   rm -rf "$WORK_DIR"
 }
 trap cleanup EXIT
 
-
-pushd $WORK_DIR
-
 echo ":: Creating source.json"
-nix-prefetch-github zammad zammad --rev $VERSION --json --fetch-submodules | jq 'del(.leaveDotGit) | del(.deepClone)' > $TARGET_DIR/source.json
-echo >> $TARGET_DIR/source.json
+nix-prefetch-github zammad zammad --rev "$VERSION" --json --fetch-submodules \
+  | jq 'del(.leaveDotGit) | del(.deepClone)' > "$WORK_DIR/source.json"
+echo >> "$WORK_DIR/source.json"
 
 echo ":: Fetching source"
-curl -L https://github.com/zammad/zammad/archive/$VERSION.tar.gz --output source.tar.gz
-tar zxf source.tar.gz
+curl -fsSL "https://github.com/zammad/zammad/archive/$VERSION.tar.gz" --output "$WORK_DIR/source.tar.gz"
+tar zxf "$WORK_DIR/source.tar.gz" -C "$WORK_DIR"
 
-if [[ ! "$SOURCE_DIR" || ! -d "$SOURCE_DIR" ]]; then
-    echo "Source directory does not exists."
-    exit 1
+if [[ ! -d "$SOURCE_DIR" ]]; then
+  echo "Source directory does not exist."
+  exit 1
 fi
 
-pushd $SOURCE_DIR
-
 echo ":: Creating gemset.nix"
-bundix --lockfile=./Gemfile.lock  --gemfile=./Gemfile --gemset=$TARGET_DIR/gemset.nix
-
-popd
-popd
-popd
+(
+  cd "$SOURCE_DIR"
+  bundix --lockfile=./Gemfile.lock --gemfile=./Gemfile --gemset="$WORK_DIR/gemset.nix"
+)
+nixfmt "$WORK_DIR/gemset.nix"
+
+cp "$WORK_DIR/source.json" "$TARGET_DIR/source.json"
+cp "$WORK_DIR/gemset.nix" "$TARGET_DIR/gemset.nix"
+
+echo ":: Updating version and pnpm dependency hash"
+cd "$NIXPKGS_DIR"
+update-source-version "$ATTR" "$VERSION" \
+  --source-key=pnpmDeps \
+  --file="$TARGET_DIR/package.nix"
