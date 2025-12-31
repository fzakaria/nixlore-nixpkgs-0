From: "Emin" <me@emin.chat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ieda: add update script for r-ryantm
Date: Wed, 31 Dec 2025 09:01:01 +0000
Message-ID: <475512.patch.1d250dd18c7a@nixpkgs.nixlore.dev>
In-Reply-To: <475512@nixpkgs.nixlore.dev>
References: <475512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475512/commits/1d250dd18c7af1b0aaa8b7d241f8ef2ce2a86412
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Emin <me@emin.chat>
---
 pkgs/by-name/ie/ieda/package.nix |  6 ++++--
 pkgs/by-name/ie/ieda/update.sh   | 20 ++++++++++++++++++++
 2 files changed, 24 insertions(+), 2 deletions(-)
 create mode 100755 pkgs/by-name/ie/ieda/update.sh

diff --git a/pkgs/by-name/ie/ieda/package.nix b/pkgs/by-name/ie/ieda/package.nix
index 5bbde5d54944..60285d5a1f73 100644
--- a/pkgs/by-name/ie/ieda/package.nix
+++ b/pkgs/by-name/ie/ieda/package.nix
@@ -28,7 +28,7 @@
 let
   rootSrc = stdenv.mkDerivation {
     pname = "iEDA-src";
-    version = "2025-12-16";
+    version = "0.1.0-unstable-2025-12-16";
     src = fetchgit {
       url = "https://gitee.com/oscc-project/iEDA";
       rev = "b73be0f1909294b56b2dbb27dba04b6cd9e0070d";
@@ -57,7 +57,7 @@ let
 in
 stdenv.mkDerivation {
   pname = "iEDA";
-  version = "0.1.0-unstable-2025-12-16";
+  version = rootSrc.version;
 
   src = rootSrc;
 
@@ -126,6 +126,8 @@ stdenv.mkDerivation {
 
   enableParallelBuild = true;
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Open-source EDA infracstructure and tools from Netlist to GDS for ASIC design";
     homepage = "https://gitee.com/oscc-project/iEDA";
diff --git a/pkgs/by-name/ie/ieda/update.sh b/pkgs/by-name/ie/ieda/update.sh
new file mode 100755
index 000000000000..8d6b034296c4
--- /dev/null
+++ b/pkgs/by-name/ie/ieda/update.sh
@@ -0,0 +1,20 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq common-updater-scripts
+
+set -eu -o pipefail
+
+latestCommit="$(curl -fs https://gitee.com/api/v5/repos/oscc-project/iEDA/commits?sha=master | jq -r '.[0].sha')"
+commitDate="$(curl -fs https://gitee.com/api/v5/repos/oscc-project/iEDA/commits/"$latestCommit" | jq -r '.commit.committer.date[:10]')"
+latestReleaseTag="$(curl -fs https://gitee.com/api/v5/repos/oscc-project/iEDA/releases/latest | jq -r '.tag_name | ltrimstr("v")')"
+
+[ "$latestCommit" != "null" ] && [ -n "$latestCommit" ] || { echo "Failed to fetch latest commit"; exit 1; }
+[ "$commitDate" != "null" ] && [ -n "$commitDate" ] || { echo "Failed to fetch commit date"; exit 1; }
+[ "$latestReleaseTag" != "null" ] && [ -n "$latestReleaseTag" ] || { echo "Failed to fetch release tag"; exit 1; }
+
+newVersion="$latestReleaseTag-unstable-$commitDate"
+
+update-source-version \
+  "$UPDATE_NIX_ATTR_PATH" \
+  "$newVersion" \
+  --rev="$latestCommit" \
+  --source-key="src.src"
