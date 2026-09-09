From: "Meow" <github@xela.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] colloid-cursors: use cursors subdir for updates
Date: Wed, 09 Sep 2026 05:49:41 +0000
Message-ID: <561506.patch.2c6c04091545@nixpkgs.nixlore.dev>
In-Reply-To: <561506@nixpkgs.nixlore.dev>
References: <561506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561506/commits/2c6c04091545fe31596ed6fe373716b50c68493e
X-GitHub-Login: itzTheMeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode (opencode/big-pickle)
---
 pkgs/by-name/co/colloid-cursors/package.nix | 10 +++----
 pkgs/by-name/co/colloid-cursors/update.sh   | 32 +++++++++++++++++++++
 2 files changed, 36 insertions(+), 6 deletions(-)
 create mode 100755 pkgs/by-name/co/colloid-cursors/update.sh

diff --git a/pkgs/by-name/co/colloid-cursors/package.nix b/pkgs/by-name/co/colloid-cursors/package.nix
index 2939b6a03ce6..d7ead5aa3eb9 100644
--- a/pkgs/by-name/co/colloid-cursors/package.nix
+++ b/pkgs/by-name/co/colloid-cursors/package.nix
@@ -2,18 +2,16 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  gitUpdater,
 }:
-
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "colloid-cursors";
-  version = "2025-07-19";
+  version = "0-unstable-2023-03-28";
 
   src = fetchFromGitHub {
     owner = "vinceliuice";
     repo = "Colloid-icon-theme";
-    tag = finalAttrs.version;
-    hash = "sha256-x2SSaIkKm1415avO7R6TPkpghM30HmMdjMFUUyPWZsk=";
+    rev = "d8bfd7339e3ab97a0c08b3e373a895119cc78ca8";
+    hash = "sha256-DOli7Ze1op1liU9xWku9tmQO0I711CstyqC+PYXvbJM=";
   };
 
   installPhase = ''
@@ -27,7 +25,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = ./update.sh;
 
   meta = {
     description = "Colloid cursor theme";
diff --git a/pkgs/by-name/co/colloid-cursors/update.sh b/pkgs/by-name/co/colloid-cursors/update.sh
new file mode 100755
index 000000000000..0ca64eb8092d
--- /dev/null
+++ b/pkgs/by-name/co/colloid-cursors/update.sh
@@ -0,0 +1,32 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i bash -p curl jq nix common-updater-scripts
+set -euo pipefail
+
+# check the `cursors/` directory for changes since it does not change with each upstream release
+
+owner=vinceliuice
+repo=Colloid-icon-theme
+path=cursors
+attr=colloid-cursors
+pkg_file=./pkgs/by-name/co/colloid-cursors/package.nix
+
+api_url_latest="https://api.github.com/repos/$owner/$repo/commits?path=$path&per_page=1"
+json_latest=$(curl -sSfL -H "Accept: application/vnd.github+json" ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "$api_url_latest")
+latest_rev=$(printf '%s' "$json_latest" | jq -r '.[0].sha')
+latest_date=$(printf '%s' "$json_latest" | jq -r '.[0].commit.committer.date' | cut -dT -f1)
+
+if [[ -z "${latest_rev:-}" || "$latest_rev" == "null" ]]; then
+  echo "Failed to fetch latest commit for path $path" >&2
+  exit 1
+fi
+
+current_rev=$(nix-instantiate --eval --strict -A "$attr.src.rev" | tr -d '"')
+if [[ "$latest_rev" == "$current_rev" ]]; then
+  echo "$attr is already at the latest cursors commit ($latest_rev)" >&2
+  echo "[]"
+  exit 0
+fi
+
+new_version="0-unstable-${latest_date}"
+
+update-source-version "$attr" "$new_version" --rev="$latest_rev" --file="$pkg_file" --ignore-same-version --print-changes
