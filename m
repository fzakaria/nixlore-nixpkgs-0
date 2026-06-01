From: "Maxim Schuwalow" <maxim.schuwalow@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cups-kyodialog: 9.4 -> 10.1
Date: Mon, 01 Jun 2026 15:44:03 +0000
Message-ID: <526756.patch.0bdf3b4dc5e5@nixpkgs.nixlore.dev>
In-Reply-To: <526756@nixpkgs.nixlore.dev>
References: <526756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526756/commits/0bdf3b4dc5e5189eed4f7f867cd8acc119aad7b4
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cups-kyodialog/package.nix | 49 +++++++------
 pkgs/by-name/cu/cups-kyodialog/update.sh   | 85 ++++++++++++++++++++++
 2 files changed, 113 insertions(+), 21 deletions(-)
 create mode 100755 pkgs/by-name/cu/cups-kyodialog/update.sh

diff --git a/pkgs/by-name/cu/cups-kyodialog/package.nix b/pkgs/by-name/cu/cups-kyodialog/package.nix
index cafda579463f..4aa732113eef 100644
--- a/pkgs/by-name/cu/cups-kyodialog/package.nix
+++ b/pkgs/by-name/cu/cups-kyodialog/package.nix
@@ -23,26 +23,31 @@
 
 assert region == "Global" || region == "EU";
 
-let
-  kyodialog_version = "9.4";
-  date = "20240521";
-in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "cups-kyodialog";
-  version = "${kyodialog_version}-${date}";
+  version = "10.1";
 
   dontStrip = true;
 
   src = fetchzip {
-    # Steps to find the release download URL:
+    # Run the update script to bump version/hash/url automatically.
+    #
+    # Kyocera's own download link isn't reproducible: its filename's
+    # embedded date has stayed "20240521" across at least two different
+    # real releases (9.4 and 10.1 both), meaning the same URL can
+    # silently serve different content later. update.sh pins an
+    # immutable Wayback Machine snapshot as the sole url instead of the
+    # live one for that reason.
+    #
+    # If that ever breaks (e.g. Kyocera restructures the download
+    # center), find the release by hand instead and edit this file
+    # directly:
     # 1. Go to https://www.kyoceradocumentsolutions.us/en/support/downloads.html
     # 2. Search for printer model, e.g. "TASKalfa 6053ci"
     # 3. Locate e.g. "Linux Print Driver (9.3)" in the list
-    urls = [
-      "https://www.kyoceradocumentsolutions.us/content/download-center-americas/us/drivers/drivers/KyoceraLinuxPackages_${date}_tar_gz.download.gz"
-      "https://web.archive.org/web/20260107200228/https://www.kyoceradocumentsolutions.us/content/download-center-americas/us/drivers/drivers/KyoceraLinuxPackages_${date}_tar_gz.download.gz"
-    ];
-    hash = "sha256-H9n4KpaLGNk5du4+BAmMjRyLmXaHap8HdNZlX/Kia4E=";
+    # 4. Snapshot the download link at https://web.archive.org/save/<url>
+    url = "https://web.archive.org/web/20260916001212/https://www.kyoceradocumentsolutions.us/content/dam/download-center-americas-cf/us/drivers/drivers/KyoceraLinuxPackages_20240521_tar_gz.download.gz";
+    hash = "sha256-jJNTNcZiIcIkXZBEp+M012eaDbdAaa9YFUJ5msfWDy0=";
     extension = "tar.gz";
     stripRoot = false;
     postFetch = ''
@@ -64,7 +69,7 @@ stdenv.mkDerivation rec {
           or (throw "unsupported system: ${stdenv.hostPlatform.system}");
     in
     ''
-      ar p "$src/Debian/${region}/kyodialog_${platform}/kyodialog_${kyodialog_version}-0_${platform}.deb" data.tar.gz | tar -xz
+      ar p "$src/Debian/${region}/kyodialog_${platform}/kyodialog_${finalAttrs.version}-0_${platform}.deb" data.tar.gz | tar -xz
     '';
 
   nativeBuildInputs = [
@@ -86,7 +91,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     # allow cups to find the ppd files
     mkdir -p $out/share/cups/model
-    mv ./usr/share/kyocera${kyodialog_version}/ppd${kyodialog_version} $out/share/cups/model/Kyocera
+    mv ./usr/share/kyocera${finalAttrs.version}/ppd${finalAttrs.version} $out/share/cups/model/Kyocera
 
     # remove absolute path prefixes to filters in ppd
     find $out -name "*.ppd" -exec sed -E -i "s:/usr/lib/cups/filter/::g" {} \;
@@ -98,20 +103,22 @@ stdenv.mkDerivation rec {
     wrapPythonProgramsIn $out/lib/cups/filter "$propagatedBuildInputs"
 
 
-    install -Dm444 usr/share/doc/kyodialog/copyright $out/share/doc/${pname}/copyright
+    install -Dm444 usr/share/doc/kyodialog/copyright $out/share/doc/${finalAttrs.pname}/copyright
   ''
   + lib.optionalString withQtGui ''
     install -D usr/bin/kyoPPDWrite_H $out/bin/kyoPPDWrite_H
-    install -D usr/bin/kyodialog${kyodialog_version} $out/bin/kyodialog
+    install -D usr/bin/kyodialog${finalAttrs.version} $out/bin/kyodialog
 
-    install -Dm444 usr/share/kyocera${kyodialog_version}/appicon_H.png $out/share/${pname}/icons/appicon_H.png
+    install -Dm444 usr/share/kyocera${finalAttrs.version}/appicon_H.png $out/share/${finalAttrs.pname}/icons/appicon_H.png
 
-    install -Dm444 usr/share/applications/kyodialog${kyodialog_version}.desktop $out/share/applications/kyodialog.desktop
+    install -Dm444 usr/share/applications/kyodialog${finalAttrs.version}.desktop $out/share/applications/kyodialog.desktop
     substituteInPlace $out/share/applications/kyodialog.desktop \
-      --replace Exec=\"/usr/bin/kyodialog${kyodialog_version}\" Exec=\"$out/bin/kyodialog\" \
-      --replace Icon=/usr/share/kyocera/appicon_H.png Icon=$out/share/${pname}/icons/appicon_H.png
+      --replace Exec=\"/usr/bin/kyodialog${finalAttrs.version}\" Exec=\"$out/bin/kyodialog\" \
+      --replace Icon=/usr/share/kyocera/appicon_H.png Icon=$out/share/${finalAttrs.pname}/icons/appicon_H.png
   '';
 
+  passthru.updateScript = [ ./update.sh ];
+
   meta = {
     description = "CUPS drivers for several Kyocera printers";
     homepage = "https://www.kyoceradocumentsolutions.com";
@@ -123,4 +130,4 @@ stdenv.mkDerivation rec {
       "x86_64-linux"
     ];
   };
-}
+})
diff --git a/pkgs/by-name/cu/cups-kyodialog/update.sh b/pkgs/by-name/cu/cups-kyodialog/update.sh
new file mode 100755
index 000000000000..12348c9f3aa6
--- /dev/null
+++ b/pkgs/by-name/cu/cups-kyodialog/update.sh
@@ -0,0 +1,85 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl perl git htmlq jq nurl python3Packages.waybackpy
+# shellcheck shell=bash
+set -euo pipefail
+
+attr="${UPDATE_NIX_ATTR_PATH:-cups-kyodialog}"
+anchor_path="/us/en/printers/ECOSYSP2040DW"
+downloads_url="https://www.kyoceradocumentsolutions.us/en/support/downloads.name-$(printf '%s' "$anchor_path" | base64 | tr -d '\n').html"
+
+repo_root=$(git rev-parse --show-toplevel)
+
+result=$(nix --extra-experimental-features nix-command eval --impure --raw --expr "
+  let
+    pkg = (import \"$repo_root\" { }).\"$attr\";
+    pos = builtins.unsafeGetAttrPos \"version\" pkg;
+  in
+  pos.file + \"\n\" + pkg.version + \"\n\" + pkg.src.url + \"\n\" + pkg.src.outputHash
+")
+
+deriv_file=$(printf '%s' "$result" | sed -n 1p)
+old_version=$(printf '%s' "$result" | sed -n 2p)
+old_url=$(printf '%s' "$result" | sed -n 3p)
+old_hash=$(printf '%s' "$result" | sed -n 4p)
+
+page_html=$(curl -sSL -A "Mozilla/5.0" "$downloads_url")
+
+catalog_json=$(htmlq -a dc-models-json '[dc-models-json]' <<< "$page_html")
+if [[ -z "$catalog_json" ]]; then
+  echo "$attr: failed to find catalog json on $downloads_url" >&2
+  exit 1
+fi
+
+entry_json=$(jq -ec '.[] | select(.resTitle == "Linux Print Driver")' <<< "$catalog_json") || {
+  echo "$attr: failed to find the Linux driver entry on $downloads_url" >&2
+  exit 1
+}
+
+new_version=$(jq -r '.title | capture("\\((?<v>[0-9.]+)\\)").v' <<<"$entry_json")
+new_link=$(jq -r '.dcLink' <<<"$entry_json")
+
+if [[ "$new_version" == "$old_version" ]]; then
+  echo "$attr: already up to date ($old_version)"
+  exit 0
+fi
+
+echo "$attr: found new version ($new_version); updating ..."
+
+live_url="https://www.kyoceradocumentsolutions.us${new_link}"
+
+echo "$attr: archiving $live_url into the Wayback Machine ..."
+
+wayback_result=$(waybackpy --url "$live_url" --save)
+
+new_url=$(sed -n '2p' <<<"$wayback_result")
+
+echo "$attr: created new Wayback url for src: $new_url"
+
+new_hash=$(
+  NEW_URL="$new_url" \
+    nurl --hash --expr "
+      let
+        pkg = (import \"$repo_root\" { }).\"$attr\";
+      in pkg.src.overrideAttrs (_: {
+        urls = [ (builtins.getEnv \"NEW_URL\") ];
+      })
+    " 2> /dev/null
+)
+
+if [[ -z "$new_hash" ]]; then
+  echo "$attr: could not determine hash for $new_url" >&2
+  exit 1
+fi
+
+# Replace literally with perl: \Q..\E quotes the search string so the SRI hash
+# and URL (which contain '+', '/', etc.) are matched verbatim, unlike sed -E.
+replace_lit() {
+  local old="$1" new="$2" file="$3"
+  OLD="$old" NEW="$new" perl -i -pe 's/\Q$ENV{OLD}\E/$ENV{NEW}/' "$file"
+}
+
+replace_lit "version = \"$old_version\"" "version = \"$new_version\"" "$deriv_file"
+replace_lit "url = \"$old_url\"" "url = \"$new_url\"" "$deriv_file"
+replace_lit "hash = \"$old_hash\"" "hash = \"$new_hash\"" "$deriv_file"
+
+echo "$attr: $old_version -> $new_version"
