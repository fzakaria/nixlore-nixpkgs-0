From: "quartz" <weirdrock@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rimsort: add auto update script
Date: Thu, 21 Aug 2025 15:54:00 +0000
Message-ID: <435600.patch.51d63d5adbd8@nixpkgs.nixlore.dev>
In-Reply-To: <435600@nixpkgs.nixlore.dev>
References: <435600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435600/commits/51d63d5adbd8def36fd5126410c1fbb93b38f9f7
X-GitHub-Login: weirdrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rimsort/package.nix |  2 ++
 pkgs/by-name/ri/rimsort/update.sh   | 11 +++++++++++
 2 files changed, 13 insertions(+)
 create mode 100755 pkgs/by-name/ri/rimsort/update.sh

diff --git a/pkgs/by-name/ri/rimsort/package.nix b/pkgs/by-name/ri/rimsort/package.nix
index 8e7d095540ba..d8928832a2ef 100644
--- a/pkgs/by-name/ri/rimsort/package.nix
+++ b/pkgs/by-name/ri/rimsort/package.nix
@@ -164,6 +164,8 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Open source mod manager for the video game RimWorld";
     homepage = "https://github.com/RimSort/RimSort";
diff --git a/pkgs/by-name/ri/rimsort/update.sh b/pkgs/by-name/ri/rimsort/update.sh
new file mode 100755
index 000000000000..203bc85432b2
--- /dev/null
+++ b/pkgs/by-name/ri/rimsort/update.sh
@@ -0,0 +1,11 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix-prefetch-github gnused
+
+set -euo pipefail
+
+nix_file="$(dirname "${BASH_SOURCE[@]}")/package.nix"
+version=$(curl -s https://api.github.com/repos/RimSort/RimSort/releases/latest | jq -r '.tag_name | sub("^v"; "")')
+hash=$(nix-prefetch-github --fetch-submodules --rev v${version} RimSort RimSort | jq '.hash')
+
+sed -i "0,/version =.*/s||version = \"$version\";|" $nix_file
+sed -i "0,/hash =.*/s||hash = $hash;|" $nix_file
