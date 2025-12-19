From: "Jonas Franke" <info@jonasfranke.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] valdi: add update script
Date: Fri, 19 Dec 2025 15:18:19 +0000
Message-ID: <472417.patch.38bee55b4156@nixpkgs.nixlore.dev>
In-Reply-To: <472417@nixpkgs.nixlore.dev>
References: <472417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472417/commits/38bee55b4156df78a874954d6a1aa31a004ea2bc
X-GitHub-Login: JonasFranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valdi/package.nix |  2 ++
 pkgs/by-name/va/valdi/update.sh   | 19 +++++++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100755 pkgs/by-name/va/valdi/update.sh

diff --git a/pkgs/by-name/va/valdi/package.nix b/pkgs/by-name/va/valdi/package.nix
index 9a2074b1ab69..8e0a3e0726de 100644
--- a/pkgs/by-name/va/valdi/package.nix
+++ b/pkgs/by-name/va/valdi/package.nix
@@ -19,6 +19,8 @@ buildNpmPackage rec {
 
   npmDepsHash = "sha256-LGgyMdhDQ4UwdtENZT/89yiQawn8SxKdth/p7evDAgk=";
 
+  passthru.updateScript = ./update.sh;
+
   meta = with lib; {
     description = "Cross-platform UI framework CLI by Snapchat";
     homepage = "https://github.com/Snapchat/Valdi";
diff --git a/pkgs/by-name/va/valdi/update.sh b/pkgs/by-name/va/valdi/update.sh
new file mode 100755
index 000000000000..6550a3bfa410
--- /dev/null
+++ b/pkgs/by-name/va/valdi/update.sh
@@ -0,0 +1,19 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i bash -p curl jq common-updater-scripts prefetch-npm-deps
+set -eu -o pipefail
+
+owner=snapchat
+repo=valdi
+path=npm_modules/cli
+pkg_file=./pkgs/by-name/va/valdi/package.nix
+
+api_url_latest="https://api.github.com/repos/$owner/$repo/commits?path=$path&per_page=1"
+json_latest=$(curl -sSfL -H "Accept: application/vnd.github+json" ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "$api_url_latest")
+latest_rev=$(printf '%s' "$json_latest" | jq -r '.[0].sha')
+
+version=$(curl -sSfL "https://raw.githubusercontent.com/$owner/$repo/$latest_rev/$path/package.json" | jq -r .version)
+
+update-source-version valdi "$version" --rev="$latest_rev"
+
+deps_hash=$(prefetch-npm-deps <(curl -sSfL "https://raw.githubusercontent.com/$owner/$repo/$latest_rev/$path/package-lock.json"))
+sed -i "s|npmDepsHash = \".*\";|npmDepsHash = \"$deps_hash\";|" "$pkg_file"
