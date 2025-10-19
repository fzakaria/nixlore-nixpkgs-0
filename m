From: "Mario Hros" <966992+k3a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openboardview: new updater which uses GitHub releases
Date: Sun, 19 Oct 2025 17:10:01 +0000
Message-ID: <453563.patch.c6f5dfd3418b@nixpkgs.nixlore.dev>
In-Reply-To: <453563@nixpkgs.nixlore.dev>
References: <453563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453563/commits/c6f5dfd3418beecabdd5927bd424152849b28dde
X-GitHub-Login: k3a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openboardview/package.nix |  5 +---
 pkgs/by-name/op/openboardview/update.sh   | 34 +++++++++++++++++++++++
 2 files changed, 35 insertions(+), 4 deletions(-)
 create mode 100755 pkgs/by-name/op/openboardview/update.sh

diff --git a/pkgs/by-name/op/openboardview/package.nix b/pkgs/by-name/op/openboardview/package.nix
index 3b65f339ecfe..87ddc96dac2f 100644
--- a/pkgs/by-name/op/openboardview/package.nix
+++ b/pkgs/by-name/op/openboardview/package.nix
@@ -3,7 +3,6 @@
   lib,
   fetchFromGitHub,
   fetchpatch,
-  gitUpdater,
   cmake,
   pkg-config,
   python3,
@@ -67,9 +66,7 @@ stdenv.mkDerivation rec {
         --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ gtk3 ]}
     '';
 
-  passthru.updateScript = gitUpdater {
-    ignoredVersions = ''.*\.90\..*'';
-  };
+  passthru.updateScript = ./update.sh;
 
   meta = with lib; {
     description = "Linux SDL/ImGui edition software for viewing .brd files";
diff --git a/pkgs/by-name/op/openboardview/update.sh b/pkgs/by-name/op/openboardview/update.sh
new file mode 100755
index 000000000000..be66a42f8d8a
--- /dev/null
+++ b/pkgs/by-name/op/openboardview/update.sh
@@ -0,0 +1,34 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update git jq
+# shellcheck shell=bash
+
+ROOT=$(git rev-parse --show-toplevel)
+ATTR=openboardview
+
+cd "$ROOT" || exit 1
+
+# get current version in nixpkgs
+CURRENT_VERSION=$(nix eval -f ./default.nix --raw "$ATTR.version")
+
+# get latest release tag
+LATEST_VERSION=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} -s 'https://api.github.com/repos/OpenBoardView/OpenBoardView/releases' | jq -r  'map(select(.prerelease == false)) | .[0].tag_name')
+
+# strip quotes
+LATEST_VERSION=${LATEST_VERSION%\"}
+LATEST_VERSION=${LATEST_VERSION#\"}
+
+if [ "$CURRENT_VERSION" = "$LATEST_VERSION" ];
+then
+  echo Already on latest version
+  exit 0
+fi
+
+PKGDIR=$(dirname "$0")
+
+# change to package directory
+cd "$PKGDIR" || exit 1
+
+# update package
+cd "$ROOT" || exit 1
+nix-update --version "$LATEST_VERSION" "$ATTR"
+
