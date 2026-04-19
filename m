From: "MCSeekeri" <mcseekeri@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] geph: switch to update.sh
Date: Sun, 19 Apr 2026 09:37:20 +0000
Message-ID: <511331.patch.6e55e843637b@nixpkgs.nixlore.dev>
In-Reply-To: <511331@nixpkgs.nixlore.dev>
References: <511331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511331/commits/6e55e843637befdef1cb91c5fdc72115450ecbc9
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geph/package.nix |  8 +------
 pkgs/by-name/ge/geph/update.sh   | 41 ++++++++++++++++++++++++++++++++
 2 files changed, 42 insertions(+), 7 deletions(-)
 create mode 100755 pkgs/by-name/ge/geph/update.sh

diff --git a/pkgs/by-name/ge/geph/package.nix b/pkgs/by-name/ge/geph/package.nix
index d09a520137e7..771a8fd22d79 100644
--- a/pkgs/by-name/ge/geph/package.nix
+++ b/pkgs/by-name/ge/geph/package.nix
@@ -11,7 +11,6 @@
   coreutils,
   iproute2,
   iptables,
-  nix-update-script,
 }:
 let
   binPath = lib.makeBinPath [
@@ -82,12 +81,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     done
   '';
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "geph5-client-v(.*)"
-    ];
-  };
+  passthru.updateScript = ./update.sh;
 
   meta = {
     description = "Modular Internet censorship circumvention system designed specifically to deal with national filtering";
diff --git a/pkgs/by-name/ge/geph/update.sh b/pkgs/by-name/ge/geph/update.sh
new file mode 100755
index 000000000000..ea81e1ea1682
--- /dev/null
+++ b/pkgs/by-name/ge/geph/update.sh
@@ -0,0 +1,41 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash coreutils git gnugrep gnused gawk common-updater-scripts
+
+set -euo pipefail
+
+script_dir=$(cd "${BASH_SOURCE[0]%/*}" && pwd)
+nixpkgs=$(realpath "$script_dir"/../../../..)
+attrPath="${UPDATE_NIX_ATTR_PATH:-geph}"
+
+if [[ -n "${UPDATE_NIX_OLD_VERSION:-}" ]]; then
+  oldVersion="$UPDATE_NIX_OLD_VERSION"
+else
+  oldVersion=$(cd "$nixpkgs" && nix-instantiate --eval -A "$attrPath.version" | tr -d '"')
+fi
+
+if [[ $# -gt 0 ]]; then
+  targetVersion="$1"
+else
+  targetVersion=$(
+    git ls-remote --tags --refs --sort="v:refname" https://github.com/geph-official/geph5.git \
+      | awk '{ print $2 }' \
+      | sed -nE 's,^refs/tags/geph5-client-v([0-9]+\.[0-9]+\.[0-9]+)$,\1,p' \
+      | tail -1
+  )
+fi
+
+if [[ -z "${targetVersion:-}" ]]; then
+  echo "Failed to find any geph5-client tags" >&2
+  exit 1
+fi
+
+if [[ "$oldVersion" == "$targetVersion" ]]; then
+  echo "geph is already up-to-date"
+  exit 0
+fi
+
+(
+  cd "$nixpkgs"
+  update-source-version "$attrPath" "$targetVersion"
+  update-source-version "$attrPath" --ignore-same-version --source-key=cargoDeps.vendorStaging
+)
