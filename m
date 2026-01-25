From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vintagestory: add update script
Date: Sun, 25 Jan 2026 14:37:22 +0000
Message-ID: <483655.patch.e04a480f1173@nixpkgs.nixlore.dev>
In-Reply-To: <483655@nixpkgs.nixlore.dev>
References: <483655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483655/commits/e04a480f1173298527382e62e9101fd674bd110e
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Edward Wawrzynski <edward.wawrzynski@protonmail.com>
---
 pkgs/by-name/vi/vintagestory/package.nix | 2 ++
 pkgs/by-name/vi/vintagestory/update.sh   | 7 +++++++
 2 files changed, 9 insertions(+)
 create mode 100755 pkgs/by-name/vi/vintagestory/update.sh

diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
index fc7026083f22..54cc33a93c20 100644
--- a/pkgs/by-name/vi/vintagestory/package.nix
+++ b/pkgs/by-name/vi/vintagestory/package.nix
@@ -120,6 +120,8 @@ stdenv.mkDerivation (finalAttrs: {
       done
     '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "In-development indie sandbox game about innovation and exploration";
     homepage = "https://www.vintagestory.at/";
diff --git a/pkgs/by-name/vi/vintagestory/update.sh b/pkgs/by-name/vi/vintagestory/update.sh
new file mode 100755
index 000000000000..ce8012232e94
--- /dev/null
+++ b/pkgs/by-name/vi/vintagestory/update.sh
@@ -0,0 +1,7 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -I../../../.. -i bash -p curl jq common-updater-scripts
+
+set -euo pipefail
+
+new_version="$(curl -sL https://mods.vintagestory.at/api/gameversions | jq -r '.gameversions | map(.name | select(contains("-") | not)) | last')"
+update-source-version vintagestory "$new_version"
