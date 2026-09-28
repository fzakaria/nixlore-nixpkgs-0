From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wootility: add update script
Date: Mon, 28 Sep 2026 17:07:32 +0000
Message-ID: <567947.patch.bb182c282b0e@nixpkgs.nixlore.dev>
In-Reply-To: <567947@nixpkgs.nixlore.dev>
References: <567947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567947/commits/bb182c282b0e1a00e89d41c55c7d7bd48bd9631d
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wootility/package.nix |  4 +++-
 pkgs/by-name/wo/wootility/update.sh   | 15 +++++++++++++++
 2 files changed, 18 insertions(+), 1 deletion(-)
 create mode 100755 pkgs/by-name/wo/wootility/update.sh

diff --git a/pkgs/by-name/wo/wootility/package.nix b/pkgs/by-name/wo/wootility/package.nix
index eb14572ea3c8..8a97ea973d69 100644
--- a/pkgs/by-name/wo/wootility/package.nix
+++ b/pkgs/by-name/wo/wootility/package.nix
@@ -10,13 +10,15 @@ let
   version = "5.4.2";
   src = fetchurl {
     url = "https://wootility-updates.ams3.cdn.digitaloceanspaces.com/wootility-linux/Wootility-${version}.AppImage";
-    sha256 = "sha256-LgvJ8haE1BTqRPfo+5oVwcDUDVSv6Og+eQJxmDJNc2g=";
+    hash = "sha512-3n73cnXW81w+7ta6+nnPymEriU9CpfKwX8DFNuxuNMMEBCyL6YgpQmxa0qKY6hr9WiiHQyuqvrSe+bXURwv31w==";
   };
 in
 
 appimageTools.wrapType2 {
   inherit pname version src;
 
+  passthru.updateScript = ./update.sh;
+
   nativeBuildInputs = [ makeWrapper ];
 
   extraInstallCommands =
diff --git a/pkgs/by-name/wo/wootility/update.sh b/pkgs/by-name/wo/wootility/update.sh
new file mode 100755
index 000000000000..5606deedee89
--- /dev/null
+++ b/pkgs/by-name/wo/wootility/update.sh
@@ -0,0 +1,15 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i bash --pure -p curl cacert
+
+set -euo pipefail
+
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
+# The electron-updater manifest is the only feed; its base64 sha512 is already SRI.
+feed=$(curl -sL 'https://wootility-updates.ams3.cdn.digitaloceanspaces.com/wootility-linux/latest-linux.yml')
+newver=$(echo "$feed" | grep -Po '^version: \K.*')
+newhash=$(echo "$feed" | grep -Po '^sha512: \K.*')
+
+sed -i package.nix \
+    -e "/^  version =/ s|\".*\"|\"$newver\"|" \
+    -e "/sha512-/ s|\".*\"|\"sha512-$newhash\"|"
