From: "DreamingCodes" <me@dreaming.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] brave-beta, brave-nightly: init at 1.90.114, 1.91.111
Date: Fri, 24 Apr 2026 18:46:43 +0000
Message-ID: <513143.patch.70fd38ed5f96@nixpkgs.nixlore.dev>
In-Reply-To: <513143@nixpkgs.nixlore.dev>
References: <513143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513143/commits/70fd38ed5f967353ab68c2bb4587e4c695edc2c2
X-GitHub-Login: Dreaming-Codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Parameterise make-brave.nix by release channel and add the beta and
nightly variants. Both channels reuse the stable builder end-to-end and
are picked up by the same update.sh.
---
 .../networking/browsers/brave/default.nix     |  2 +
 .../networking/browsers/brave/make-brave.nix  | 71 ++++++++++----
 .../browsers/brave/packages/brave-beta.nix    | 21 ++++
 .../browsers/brave/packages/brave-nightly.nix | 17 ++++
 .../browsers/brave/packages/brave.nix         |  1 +
 .../networking/browsers/brave/update.sh       | 95 ++++++++++++++++---
 pkgs/top-level/all-packages.nix               |  2 +
 7 files changed, 181 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/applications/networking/browsers/brave/packages/brave-beta.nix
 create mode 100644 pkgs/applications/networking/browsers/brave/packages/brave-nightly.nix

diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
index 85bf662af5d2..baac834951af 100644
--- a/pkgs/applications/networking/browsers/brave/default.nix
+++ b/pkgs/applications/networking/browsers/brave/default.nix
@@ -5,4 +5,6 @@ let
 in
 {
   brave = mkBrave ./packages/brave.nix;
+  brave-beta = mkBrave ./packages/brave-beta.nix;
+  brave-nightly = mkBrave ./packages/brave-nightly.nix;
 }
diff --git a/pkgs/applications/networking/browsers/brave/make-brave.nix b/pkgs/applications/networking/browsers/brave/make-brave.nix
index 5fcfbed63c3a..cdc3e87d60a9 100644
--- a/pkgs/applications/networking/browsers/brave/make-brave.nix
+++ b/pkgs/applications/networking/browsers/brave/make-brave.nix
@@ -83,6 +83,10 @@
   # sources as data rather than positional arguments lets channel-specific
   # package.nix files drop platforms that upstream hasn't published yet.
   archives,
+  # Release channel: "stable", "beta" or "nightly". Selects the upstream
+  # filesystem layout (opt directory, desktop files, icon names, darwin app
+  # bundle name) produced by the matching .deb / .zip artifact.
+  channel ? "stable",
 }:
 
 let
@@ -97,6 +101,32 @@ let
     escapeShellArg
     ;
 
+  # Suffix used by upstream for non-stable channels in directory names, desktop
+  # file names and icon file stems.
+  channelDashSuffix = if channel == "stable" then "" else "-${channel}";
+  channelDotSuffix = if channel == "stable" then "" else ".${channel}";
+  channelSpaceSuffix =
+    if channel == "stable" then
+      ""
+    else
+      " ${lib.toUpper (lib.substring 0 1 channel)}${lib.substring 1 (-1) channel}";
+
+  # /opt/brave.com/<optName>/
+  optName = "brave" + channelDashSuffix;
+  # Basename used for .desktop, gnome-control-center xml and icon files.
+  fileBase = "brave-browser" + channelDashSuffix;
+  # Secondary .desktop app-id.
+  appId = "com.brave.Browser" + channelDotSuffix;
+  # Upstream shell wrapper inside /opt.
+  innerWrapper = fileBase;
+  # macOS .app bundle name (inside the zip).
+  darwinApp = "Brave Browser" + channelSpaceSuffix;
+  # Upstream Exec= target in .desktop files (replaced with our wrapper).
+  # Stable uniquely uses "brave-browser-stable" rather than "brave-browser".
+  upstreamBin = if channel == "stable" then "brave-browser-stable" else fileBase;
+  # Upstream icon filename suffix ("_beta", "_nightly", or empty for stable).
+  iconSuffix = if channel == "stable" then "" else "_${channel}";
+
   deps = [
     alsa-lib
     at-spi2-atk
@@ -210,27 +240,27 @@ stdenv.mkDerivation {
       cp -R usr/share $out
       cp -R opt/ $out/opt
 
-      export BINARYWRAPPER=$out/opt/brave.com/brave/brave-browser
+      export BINARYWRAPPER=$out/opt/brave.com/${optName}/${innerWrapper}
 
       # Fix path to bash in $BINARYWRAPPER
       substituteInPlace $BINARYWRAPPER \
           --replace-fail /bin/bash ${stdenv.shell} \
           --replace-fail 'CHROME_WRAPPER' 'WRAPPER'
 
-      ln -sf $BINARYWRAPPER $out/bin/brave
+      ln -sf $BINARYWRAPPER $out/bin/${pname}
 
-      for exe in $out/opt/brave.com/brave/{brave,chrome_crashpad_handler}; do
+      for exe in $out/opt/brave.com/${optName}/{brave,chrome_crashpad_handler}; do
           patchelf \
               --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
               --set-rpath "${rpath}" $exe
       done
 
       # Fix paths
-      substituteInPlace $out/share/applications/{brave-browser,com.brave.Browser}.desktop \
-          --replace-fail /usr/bin/brave-browser-stable $out/bin/brave
-      substituteInPlace $out/share/gnome-control-center/default-apps/brave-browser.xml \
+      substituteInPlace $out/share/applications/{${fileBase},${appId}}.desktop \
+          --replace-fail /usr/bin/${upstreamBin} $out/bin/${pname}
+      substituteInPlace $out/share/gnome-control-center/default-apps/${fileBase}.xml \
           --replace-fail /opt/brave.com $out/opt/brave.com
-      substituteInPlace $out/opt/brave.com/brave/default-app-block \
+      substituteInPlace $out/opt/brave.com/${optName}/default-app-block \
           --replace-fail /opt/brave.com $out/opt/brave.com
 
       # Correct icons location
@@ -238,13 +268,13 @@ stdenv.mkDerivation {
 
       for icon in ''${icon_sizes[*]}
       do
-          mkdir -p $out/share/icons/hicolor/$icon\x$icon/apps
-          ln -s $out/opt/brave.com/brave/product_logo_$icon.png $out/share/icons/hicolor/$icon\x$icon/apps/brave-browser.png
+          mkdir -p $out/share/icons/hicolor/''${icon}x''${icon}/apps
+          ln -s $out/opt/brave.com/${optName}/product_logo_''${icon}${iconSuffix}.png $out/share/icons/hicolor/''${icon}x''${icon}/apps/${fileBase}.png
       done
 
       # Replace xdg-settings and xdg-mime
-      ln -sf ${xdg-utils}/bin/xdg-settings $out/opt/brave.com/brave/xdg-settings
-      ln -sf ${xdg-utils}/bin/xdg-mime $out/opt/brave.com/brave/xdg-mime
+      ln -sf ${xdg-utils}/bin/xdg-settings $out/opt/brave.com/${optName}/xdg-settings
+      ln -sf ${xdg-utils}/bin/xdg-mime $out/opt/brave.com/${optName}/xdg-mime
 
       runHook postInstall
     ''
@@ -253,9 +283,9 @@ stdenv.mkDerivation {
 
       mkdir -p $out/{Applications,bin}
 
-      cp -r . "$out/Applications/Brave Browser.app"
+      cp -r . "$out/Applications/${darwinApp}.app"
 
-      makeWrapper "$out/Applications/Brave Browser.app/Contents/MacOS/Brave Browser" $out/bin/brave
+      makeWrapper "$out/Applications/${darwinApp}.app/Contents/MacOS/${darwinApp}" $out/bin/${pname}
 
       runHook postInstall
     '';
@@ -288,14 +318,22 @@ stdenv.mkDerivation {
 
   installCheckPhase = ''
     # Bypass upstream wrapper which suppresses errors
-    $out/opt/brave.com/brave/brave --version
+    $out/opt/brave.com/${optName}/brave --version
   '';
 
   passthru.updateScript = ./update.sh;
 
   meta = {
-    homepage = "https://brave.com/";
-    description = "Privacy-oriented browser for Desktop and Laptop computers";
+    homepage =
+      {
+        stable = "https://brave.com/";
+        beta = "https://brave.com/download-beta/";
+        nightly = "https://brave.com/download-nightly/";
+      }
+      .${channel};
+    description =
+      "Privacy-oriented browser for Desktop and Laptop computers"
+      + lib.optionalString (channel != "stable") " (${channel} channel)";
     changelog =
       "https://github.com/brave/brave-browser/blob/master/CHANGELOG_DESKTOP.md#"
       + lib.replaceStrings [ "." ] [ "" ] version;
@@ -311,6 +349,7 @@ stdenv.mkDerivation {
       jefflabonte
       nasirhm
       buckley310
+      Dreaming-Codes
     ];
     platforms = builtins.attrNames archives;
     mainProgram = pname;
diff --git a/pkgs/applications/networking/browsers/brave/packages/brave-beta.nix b/pkgs/applications/networking/browsers/brave/packages/brave-beta.nix
new file mode 100644
index 000000000000..37c4f70a0339
--- /dev/null
+++ b/pkgs/applications/networking/browsers/brave/packages/brave-beta.nix
@@ -0,0 +1,21 @@
+# Expression generated by update.sh; do not edit it by hand!
+rec {
+  pname = "brave-beta";
+  version = "1.90.114";
+  channel = "beta";
+
+  archives = {
+    x86_64-linux = {
+      url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-beta_${version}_amd64.deb";
+      hash = "sha256-MzeQfRbXXSkNXEZMtIYdx0dNjrghs5k3PLtwxW2TMrQ=";
+    };
+    aarch64-darwin = {
+      url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-v${version}-darwin-arm64.zip";
+      hash = "sha256-LTPmUxhMsA64ue9nOgdtG4ZeIQLIs3fN+RwU0zwOIj8=";
+    };
+    x86_64-darwin = {
+      url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-v${version}-darwin-x64.zip";
+      hash = "sha256-4N0ptaQWRTCX5qgrsxjtjH2SJCW1lo0gvcz1AFclB40=";
+    };
+  };
+}
diff --git a/pkgs/applications/networking/browsers/brave/packages/brave-nightly.nix b/pkgs/applications/networking/browsers/brave/packages/brave-nightly.nix
new file mode 100644
index 000000000000..7bf8bec79e77
--- /dev/null
+++ b/pkgs/applications/networking/browsers/brave/packages/brave-nightly.nix
@@ -0,0 +1,17 @@
+# Expression generated by update.sh; do not edit it by hand!
+rec {
+  pname = "brave-nightly";
+  version = "1.91.111";
+  channel = "nightly";
+
+  archives = {
+    aarch64-linux = {
+      url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_arm64.deb";
+      hash = "sha256-w15g4UgRp2RS3dJc2YnQz7M/mb0ws0FuBSdqxskTZr4=";
+    };
+    x86_64-linux = {
+      url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
+      hash = "sha256-cLUrgG1MYPtAuJe240c64isQxYq8A27KX1bipRXjSyo=";
+    };
+  };
+}
diff --git a/pkgs/applications/networking/browsers/brave/packages/brave.nix b/pkgs/applications/networking/browsers/brave/packages/brave.nix
index dddbbdfdec5a..7276b24d0441 100644
--- a/pkgs/applications/networking/browsers/brave/packages/brave.nix
+++ b/pkgs/applications/networking/browsers/brave/packages/brave.nix
@@ -2,6 +2,7 @@
 rec {
   pname = "brave";
   version = "1.91.168";
+  channel = "stable";
 
   archives = {
     aarch64-linux = {
diff --git a/pkgs/applications/networking/browsers/brave/update.sh b/pkgs/applications/networking/browsers/brave/update.sh
index e12adc3bf379..4894670c2c7e 100755
--- a/pkgs/applications/networking/browsers/brave/update.sh
+++ b/pkgs/applications/networking/browsers/brave/update.sh
@@ -5,10 +5,10 @@
 # Regenerates pkgs/applications/networking/browsers/brave/packages/*.nix.
 #
 # Stable Brave is resolved via GitHub's /releases/latest endpoint, which by
-# definition skips drafts and prereleases. Upstream tags a release either as
-# stable, beta or nightly depending on which channel's builds it ships; there
-# is no reliable signal in the release metadata beyond the asset filenames,
-# so we identify each asset by its deterministic name pattern.
+# definition skips drafts and prereleases. Beta and nightly don't have a
+# reliable release-level signal (the `prerelease` flag is set inconsistently
+# upstream), so we paginate through recent releases and pick the newest one
+# whose asset list contains the channel-specific .deb.
 
 set -euo pipefail
 
@@ -17,10 +17,66 @@ SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
 GH_AUTH=(${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"})
 REPO="brave/brave-browser"
 
+# Pagination tuning for release lookups. PAGE_SIZE is the GitHub API maximum.
+# MAX_PAGES is a safety cap: with 100 releases/page and Brave's cadence of
+# several builds per week, 5 pages covers well over a month of history, which
+# is far more than the ~2-week gap we've historically seen between an
+# infrequent variant's tag and HEAD of the releases feed.
+PAGE_SIZE=100
+MAX_PAGES=5
+
 sri_hash() {
   nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 "$1")"
 }
 
+# Picks the newest release in a (newest-first) list whose assets include an
+# entry matching the template (with ${version} substituted by the release's
+# own tag). Prints the release JSON on success, or "null" if no match.
+match_release_in_page() {
+  local releasesJson="$1" template="$2"
+
+  jq -c --arg tmpl "$template" '
+    map(select(
+      . as $r
+      | $r.assets
+      | map(.name)
+      | any(. == ($tmpl | gsub("\\$\\{version\\}"; $r.tag_name | ltrimstr("v"))))
+    ))
+    | first
+  ' <<<"$releasesJson"
+}
+
+# Finds the newest release with a matching asset, paginating through the
+# GitHub releases feed as needed. Fails loudly if nothing turns up within
+# MAX_PAGES so a silent update-script regression can't ship empty archives.
+find_release_with_asset() {
+  local template="$1"
+  local page=1
+
+  while (( page <= MAX_PAGES )); do
+    local releasesJson
+    releasesJson="$(curl --fail -s "${GH_AUTH[@]}" \
+      "https://api.github.com/repos/${REPO}/releases?per_page=${PAGE_SIZE}&page=${page}")"
+
+    # An empty page means we've walked off the end of the release history.
+    if [[ "$(jq -r 'length' <<<"$releasesJson")" == "0" ]]; then
+      break
+    fi
+
+    local match
+    match="$(match_release_in_page "$releasesJson" "$template")"
+    if [[ "$match" != "null" ]]; then
+      printf '%s' "$match"
+      return 0
+    fi
+
+    page=$(( page + 1 ))
+  done
+
+  echo "update.sh: no release with asset matching '${template}' found within ${MAX_PAGES} pages of ${PAGE_SIZE}" >&2
+  return 1
+}
+
 # Emits a `<platform> = { url = ...; hash = ...; };` block if the release has
 # an asset matching the given filename template. The generated Nix keeps
 # `${version}` interpolations so subsequent bumps only refresh hashes.
@@ -52,13 +108,14 @@ EOF
 
 # Writes pkgs/.../packages/<pname>.nix for one (pname, release) pair.
 #
-# $1: pname (e.g. "brave")
-# $2: release JSON object
-# $3: Linux .deb filename stem (e.g. "brave-browser")
-# $4: macOS .zip filename stem (always "brave" for the regular browser; each
+# $1: pname
+# $2: release channel ("stable", "beta" or "nightly")
+# $3: release JSON object
+# $4: Linux .deb filename stem (e.g. "brave-browser")
+# $5: macOS .zip filename stem (always "brave" for the regular browser; each
 #     release tag uniquely identifies the channel)
 write_package_nix() {
-  local pname="$1" releaseJson="$2" debStem="$3" darwinStem="$4"
+  local pname="$1" channel="$2" releaseJson="$3" debStem="$4" darwinStem="$5"
 
   local version
   version="$(jq -r '.tag_name | ltrimstr("v")' <<<"$releaseJson")"
@@ -71,6 +128,7 @@ write_package_nix() {
     echo 'rec {'
     echo "  pname = \"${pname}\";"
     echo "  version = \"${version}\";"
+    echo "  channel = \"${channel}\";"
     echo ''
     echo '  archives = {'
     emit_archive_entry "$releaseJson" "$version" "${debStem}_\${version}_arm64.deb"      "aarch64-linux"
@@ -82,8 +140,21 @@ write_package_nix() {
   } > "$outFile"
 }
 
-# Stable: GitHub's /releases/latest endpoint always points at the newest
-# non-prerelease, non-draft release, which matches the stable channel.
+# Stable is the only channel where GitHub's metadata reliably identifies
+# the right release: /releases/latest excludes drafts and prereleases by
+# definition and always surfaces the stable-channel tag.
 stableJson="$(curl --fail -s "${GH_AUTH[@]}" \
   "https://api.github.com/repos/${REPO}/releases/latest")"
-write_package_nix "brave" "$stableJson" "brave-browser" "brave"
+write_package_nix "brave" "stable" "$stableJson" "brave-browser" "brave"
+
+# pname, channel, deb stem, darwin zip stem
+channels=(
+  "brave-beta    beta    brave-browser-beta    brave"
+  "brave-nightly nightly brave-browser-nightly brave"
+)
+
+for entry in "${channels[@]}"; do
+  read -r pname channel debStem darwinStem <<<"$entry"
+  releaseJson="$(find_release_with_asset "${debStem}_\${version}_amd64.deb")"
+  write_package_nix "$pname" "$channel" "$releaseJson" "$debStem" "$darwinStem"
+done
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bf0e69ff78cf..66b4157d43c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8807,6 +8807,8 @@ with pkgs;
 
   inherit (callPackage ../applications/networking/browsers/brave { })
     brave
+    brave-beta
+    brave-nightly
     ;
 
   cni = callPackage ../applications/networking/cluster/cni { };
