From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] keyguard: use `postGradleUpdate` to fetch deps for all archs
Date: Sat, 28 Feb 2026 21:34:25 +0000
Message-ID: <495316.patch.332652f571b1@nixpkgs.nixlore.dev>
In-Reply-To: <495316@nixpkgs.nixlore.dev>
References: <495316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495316/commits/332652f571b1ab96044afcc0161a928955c07d2b
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keyguard/package.nix |  6 ++++++
 pkgs/by-name/ke/keyguard/update.sh   | 13 +++++++------
 2 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
index 1e80a9299b5d..2e5f306d9425 100644
--- a/pkgs/by-name/ke/keyguard/package.nix
+++ b/pkgs/by-name/ke/keyguard/package.nix
@@ -41,6 +41,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   gradleUpdateTask = finalAttrs.gradleBuildTask;
 
+  # fetch dependencies for all supported Linux architectures
+  postGradleUpdate = ''
+    gradle :desktopApp:nixDownloadDeps -Dos.family=linux -Dos.arch=amd64
+    gradle :desktopApp:nixDownloadDeps -Dos.family=linux -Dos.arch=aarch64
+  '';
+
   gradleInitScript = writeText "empty-init-script.gradle" "";
 
   mitmCache = gradle_9.fetchDeps {
diff --git a/pkgs/by-name/ke/keyguard/update.sh b/pkgs/by-name/ke/keyguard/update.sh
index 872efbf61632..e3119be3c96f 100755
--- a/pkgs/by-name/ke/keyguard/update.sh
+++ b/pkgs/by-name/ke/keyguard/update.sh
@@ -1,21 +1,20 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=./. -i bash -p bash nix curl coreutils jq common-updater-scripts
+#!nix-shell -i bash -p nix curl coreutils jq common-updater-scripts
 
 set -eou pipefail
 
 ROOT="$(dirname "$(readlink -f "$0")")"
 
-latest=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/AChep/keyguard-app/releases/latest)
+latest=$(curl -sL https://api.github.com/repos/AChep/keyguard-app/releases/latest)
 latestTag=$(echo "$latest" | jq -r ".tag_name")
 latestName=$(echo "$latest" | jq -r ".name")
 latestVersion=$(echo "$latestName" | awk -F'v|-' '{print $2}')
 
-currentVersion=$(nix-instantiate --eval -E "with import ./. {}; keyguard.version" | tr -d '"')
 
 echo "latest  version: $latestVersion"
-echo "current version: $currentVersion"
+echo "current version: $UPDATE_NIX_OLD_VERSION"
 
-if [[ "$latestVersion" == "$currentVersion" ]]; then
+if [[ "$latestVersion" == "$UPDATE_NIX_OLD_VERSION" ]]; then
     echo "package is up-to-date"
     exit 0
 fi
@@ -25,4 +24,6 @@ update-source-version keyguard $latestVersion $hash
 
 sed -i 's/tag = "r[0-9]\+\(\.[0-9]\+\)\?";/tag = "'"$latestTag"'";/g' "$ROOT/package.nix"
 
-$(nix-build -A keyguard.mitmCache.updateScript)
+# the only thing preventing us simply using `nix-update-script` is the weird
+# tagging practice of upstream
+nix-update --version skip keyguard
