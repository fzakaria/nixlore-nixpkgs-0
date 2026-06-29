From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jan: add update script
Date: Mon, 29 Jun 2026 18:15:12 +0000
Message-ID: <536752.patch.83891d702c23@nixpkgs.nixlore.dev>
In-Reply-To: <536752@nixpkgs.nixlore.dev>
References: <536752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536752/commits/83891d702c23085f35b15c93de8bb36453c12a17
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 4.8)
---
 pkgs/by-name/ja/jan/package.nix |  5 ++++-
 pkgs/by-name/ja/jan/update.sh   | 24 ++++++++++++++++++++++++
 2 files changed, 28 insertions(+), 1 deletion(-)
 create mode 100755 pkgs/by-name/ja/jan/update.sh

diff --git a/pkgs/by-name/ja/jan/package.nix b/pkgs/by-name/ja/jan/package.nix
index 80c0c89f5688..932c973d6547 100644
--- a/pkgs/by-name/ja/jan/package.nix
+++ b/pkgs/by-name/ja/jan/package.nix
@@ -29,6 +29,8 @@ let
     src = linux-src;
   };
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     changelog = "https://github.com/janhq/jan/releases/tag/v${version}";
     description = "Jan is an open source alternative to ChatGPT that runs 100% offline on your computer";
@@ -56,13 +58,14 @@ let
         cudaPackages.cudatoolkit
       ];
 
-    inherit meta;
+    inherit passthru meta;
   };
 
   darwin = stdenv.mkDerivation {
     inherit
       pname
       version
+      passthru
       meta
       ;
 
diff --git a/pkgs/by-name/ja/jan/update.sh b/pkgs/by-name/ja/jan/update.sh
new file mode 100755
index 000000000000..453ad670202c
--- /dev/null
+++ b/pkgs/by-name/ja/jan/update.sh
@@ -0,0 +1,24 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash nixVersions.latest curl coreutils jq common-updater-scripts
+
+set -euo pipefail
+
+latestTag=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/janhq/jan/releases/latest | jq -r ".tag_name")
+latestVersion="${latestTag#v}"
+currentVersion=$(nix-instantiate --eval -E "with import ./. {}; jan.version" | tr -d '"')
+
+echo "latest  version: $latestVersion"
+echo "current version: $currentVersion"
+
+if [[ "$latestVersion" == "$currentVersion" ]]; then
+    echo "package is up-to-date"
+    exit 0
+fi
+
+linuxUrl="https://github.com/janhq/jan/releases/download/v$latestVersion/Jan_${latestVersion}_amd64.AppImage"
+linuxHash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$(nix-prefetch-url "$linuxUrl")")
+update-source-version jan "$latestVersion" "$linuxHash" --system=x86_64-linux --ignore-same-version
+
+darwinUrl="https://github.com/janhq/jan/releases/download/v$latestVersion/jan-mac-universal-${latestVersion}.zip"
+darwinHash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$(nix-prefetch-url --unpack "$darwinUrl")")
+update-source-version jan "$latestVersion" "$darwinHash" --system=aarch64-darwin --ignore-same-version
