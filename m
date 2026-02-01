From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] notesnook: add update script
Date: Sun, 01 Feb 2026 07:40:03 +0000
Message-ID: <485860.patch.cdbbb3f899c9@nixpkgs.nixlore.dev>
In-Reply-To: <485860@nixpkgs.nixlore.dev>
References: <485860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485860/commits/cdbbb3f899c982cd385f4651ec4c1a7341d16470
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notesnook/package.nix |  6 ++++++
 pkgs/by-name/no/notesnook/update.sh   | 26 ++++++++++++++++++++++++++
 2 files changed, 32 insertions(+)
 create mode 100755 pkgs/by-name/no/notesnook/update.sh

diff --git a/pkgs/by-name/no/notesnook/package.nix b/pkgs/by-name/no/notesnook/package.nix
index 582e567759bf..4dd5d282e9ae 100644
--- a/pkgs/by-name/no/notesnook/package.nix
+++ b/pkgs/by-name/no/notesnook/package.nix
@@ -35,6 +35,10 @@ let
       .${system} or throwSystem;
   };
 
+  passthru = {
+    updateScript = ./update.sh;
+  };
+
   appimageContents = appimageTools.extractType2 {
     inherit pname version src;
   };
@@ -67,6 +71,7 @@ let
       version
       src
       meta
+      passthru
       ;
 
     nativeBuildInputs = [ makeWrapper ];
@@ -91,6 +96,7 @@ let
       version
       src
       meta
+      passthru
       ;
 
     nativeBuildInputs = [ _7zz ];
diff --git a/pkgs/by-name/no/notesnook/update.sh b/pkgs/by-name/no/notesnook/update.sh
new file mode 100755
index 000000000000..ed977f182a0d
--- /dev/null
+++ b/pkgs/by-name/no/notesnook/update.sh
@@ -0,0 +1,26 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash curl jq common-updater-scripts
+
+set -xe
+
+latestTag=$(curl ${GITHUB_TOKEN:+-u":$GITHUB_TOKEN"} https://api.github.com/repos/streetwriters/notesnook/releases/latest | jq -r ".tag_name")
+latestVersion="$(expr "$latestTag" : 'v\(.*\)')"
+currentVersion=$(nix-instantiate --eval -E "with import ./. {}; notesnook.version or (lib.getVersion notesnook)" | tr -d '"')
+
+echo "latest  version: $latestVersion"
+echo "current version: $currentVersion"
+
+if [[ "$latestVersion" == "$currentVersion" ]]; then
+    echo "package is up-to-date"
+    exit 0
+fi
+
+for i in \
+  "x86_64-linux linux_x86_64.AppImage" \
+  "aarch64-linux linux_arm64.AppImage" \
+  "x86_64-darwin mac_x64.dmg" \
+  "aarch64-darwin mac_arm64.dmg"; do
+  set -- $i
+  hash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "https://github.com/streetwriters/notesnook/releases/download/v$latestVersion/notesnook_$2")")
+  update-source-version notesnook $latestVersion $hash --system=$1 --ignore-same-version
+done
