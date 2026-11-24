From: "Alexander Nabokikh" <alexander.nabokikh@olx.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinycast: v0.11.13-beta.111 -> v0.12.15
Date: Tue, 24 Nov 2026 06:29:52 +0000
Message-ID: <592443.patch.f5ef7a8f1e88@nixpkgs.nixlore.dev>
In-Reply-To: <592443@nixpkgs.nixlore.dev>
References: <592443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592443/commits/f5ef7a8f1e889548208837cfab7ffdd3661a6cd7
X-GitHub-Login: AlexNabokikh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinycast/package.nix  | 12 ++++++------
 pkgs/by-name/ti/tinycast/sources.json |  6 +++---
 pkgs/by-name/ti/tinycast/update.sh    | 26 ++++++++------------------
 3 files changed, 17 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/ti/tinycast/package.nix b/pkgs/by-name/ti/tinycast/package.nix
index ba2bc43e39a4..d45a82d8a603 100644
--- a/pkgs/by-name/ti/tinycast/package.nix
+++ b/pkgs/by-name/ti/tinycast/package.nix
@@ -17,7 +17,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   src = fetchurl {
-    url = "https://github.com/abue-ammar/tinycast/releases/download/${sources.tag}/Tinycast-${sources.version}.dmg";
+    url = "https://github.com/abue-ammar/tinycast/releases/download/${sources.tag}/Tinycast-Universal-${sources.version}.dmg";
     inherit (sources) hash;
   };
 
@@ -29,13 +29,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   # Tinycast.dmg is APFS formatted, which is unsupported by undmg.
   nativeBuildInputs = [ _7zz ];
 
-  sourceRoot = "Tinycast Beta.app";
+  sourceRoot = "Tinycast.app";
 
   installPhase = ''
     runHook preInstall
 
-    mkdir -p "$out/Applications/Tinycast Beta.app"
-    cp -R . "$out/Applications/Tinycast Beta.app"
+    mkdir -p "$out/Applications/Tinycast.app"
+    cp -R . "$out/Applications/Tinycast.app"
 
     runHook postInstall
   '';
@@ -43,10 +43,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   passthru.updateScript = ./update.sh;
 
   meta = {
-    description = "Beta release of Tinycast, a native macOS launcher, hotkeys, and clipboard history";
+    description = "Native macOS launcher with hotkeys and clipboard history";
     homepage = "https://github.com/abue-ammar/tinycast";
     changelog = "https://github.com/abue-ammar/tinycast/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.agpl3Only;
+    license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ pwnwriter ];
     platforms = [
       "aarch64-darwin"
diff --git a/pkgs/by-name/ti/tinycast/sources.json b/pkgs/by-name/ti/tinycast/sources.json
index 960719b9b620..8c6e6ca1a4ea 100644
--- a/pkgs/by-name/ti/tinycast/sources.json
+++ b/pkgs/by-name/ti/tinycast/sources.json
@@ -1,5 +1,5 @@
 {
-  "version": "0.11.13-beta.111",
-  "tag": "v0.11.13-beta.111",
-  "hash": "sha256-KA+a0nCXxUZ0KylS7NJGlDTCbgtwVhHoueTXgjX68pM="
+  "version": "0.12.15",
+  "tag": "v0.12.15",
+  "hash": "sha256-Y46e+oJ1U+w4lb+GgKXcRDyUvBq/z8cjtwmN1vVIF24="
 }
diff --git a/pkgs/by-name/ti/tinycast/update.sh b/pkgs/by-name/ti/tinycast/update.sh
index 322017177628..4f766b85a1db 100755
--- a/pkgs/by-name/ti/tinycast/update.sh
+++ b/pkgs/by-name/ti/tinycast/update.sh
@@ -8,25 +8,15 @@ cd "$(dirname "$0")"
 repo="abue-ammar/tinycast"
 old_version=$(jq -r ".version" sources.json)
 
-release=$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
-  "https://api.github.com/repos/${repo}/releases?per_page=100" \
-  | jq '
-    [
-      .[]
-      | select(.prerelease == true)
-      | select(.tag_name | test("^v[0-9]+\\.[0-9]+\\.[0-9]+-beta\\.[0-9]+$"))
-    ]
-    | sort_by(.published_at)
-    | last
-  ')
-
-tag=$(jq -r ".tag_name" <<< "$release")
-version="${tag#v}"
+release=$(curl -fsSL ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
+  "https://api.github.com/repos/${repo}/releases/latest")
 
-if [[ -z "$tag" || "$tag" == "null" ]]; then
-  echo "No Tinycast beta release found"
+tag=$(jq -r '.tag_name // empty' <<< "$release")
+if [[ ! "$tag" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
+  echo "No Tinycast stable release found"
   exit 1
 fi
+version="${tag#v}"
 
 if [[ "$old_version" == "$version" ]]; then
   echo "tinycast is already up to date at $version"
@@ -35,10 +25,10 @@ fi
 
 echo "Updating tinycast from $old_version to $version"
 
-asset_url=$(jq -r --arg name "Tinycast-${version}.dmg" '.assets[] | select(.name == $name) | .browser_download_url' <<< "$release")
+asset_url=$(jq -r --arg name "Tinycast-Universal-${version}.dmg" '.assets[] | select(.name == $name) | .browser_download_url' <<< "$release")
 
 if [[ -z "$asset_url" || "$asset_url" == "null" ]]; then
-  echo "No Tinycast Beta DMG asset found for $tag"
+  echo "No Tinycast Universal DMG asset found for $tag"
   exit 1
 fi
 
