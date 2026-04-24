From: "DreamingCodes" <me@dreaming.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] brave-origin-beta, brave-origin-nightly: init at 1.91.110, 1.91.111
Date: Fri, 24 Apr 2026 18:46:44 +0000
Message-ID: <513143.patch.2eecf82732e5@nixpkgs.nixlore.dev>
In-Reply-To: <513143@nixpkgs.nixlore.dev>
References: <513143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513143/commits/2eecf82732e5a211964c91ac8e70d6bac8c56213
X-GitHub-Login: Dreaming-Codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Brave Origin is a stripped-down Brave variant (no rewards, wallet, AI,
etc.) shipped only as beta and nightly. Add it through the shared
make-brave.nix by introducing a flavor parameter.
---
 .../networking/browsers/brave/default.nix     |  2 +
 .../networking/browsers/brave/make-brave.nix  | 90 ++++++++++++++-----
 .../brave/packages/brave-origin-beta.nix      | 26 ++++++
 .../brave/packages/brave-origin-nightly.nix   | 18 ++++
 .../networking/browsers/brave/update.sh       | 14 ++-
 pkgs/top-level/all-packages.nix               |  2 +
 6 files changed, 127 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/applications/networking/browsers/brave/packages/brave-origin-beta.nix
 create mode 100644 pkgs/applications/networking/browsers/brave/packages/brave-origin-nightly.nix

diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
index baac834951af..f63d64fc21f9 100644
--- a/pkgs/applications/networking/browsers/brave/default.nix
+++ b/pkgs/applications/networking/browsers/brave/default.nix
@@ -7,4 +7,6 @@ in
   brave = mkBrave ./packages/brave.nix;
   brave-beta = mkBrave ./packages/brave-beta.nix;
   brave-nightly = mkBrave ./packages/brave-nightly.nix;
+  brave-origin-beta = mkBrave ./packages/brave-origin-beta.nix;
+  brave-origin-nightly = mkBrave ./packages/brave-origin-nightly.nix;
 }
diff --git a/pkgs/applications/networking/browsers/brave/make-brave.nix b/pkgs/applications/networking/browsers/brave/make-brave.nix
index cdc3e87d60a9..4e0cd970187c 100644
--- a/pkgs/applications/networking/browsers/brave/make-brave.nix
+++ b/pkgs/applications/networking/browsers/brave/make-brave.nix
@@ -87,6 +87,10 @@
   # filesystem layout (opt directory, desktop files, icon names, darwin app
   # bundle name) produced by the matching .deb / .zip artifact.
   channel ? "stable",
+  # Upstream product flavor: "browser" (the regular Brave) or "origin" (the
+  # stripped-down Brave Origin). Origin has no stable channel upstream, so
+  # flavor = "origin" implies channel != "stable".
+  flavor ? "browser",
 }:
 
 let
@@ -101,8 +105,42 @@ let
     escapeShellArg
     ;
 
-  # Suffix used by upstream for non-stable channels in directory names, desktop
-  # file names and icon file stems.
+  # Flavor-specific naming stems. browser follows the historical Brave layout;
+  # origin uses a parallel tree under /opt/brave.com/brave-origin-<channel>/.
+  flavorData = {
+    browser = {
+      optStem = "brave";
+      fileStem = "brave-browser";
+      appIdStem = "com.brave.Browser";
+      darwinStem = "Brave Browser";
+      changelogFile = "CHANGELOG_DESKTOP.md";
+      # browser ships its icons with a channel suffix in the filename.
+      iconsCarryChannelSuffix = true;
+      homepages = {
+        stable = "https://brave.com/";
+        beta = "https://brave.com/download-beta/";
+        nightly = "https://brave.com/download-nightly/";
+      };
+    };
+    origin = {
+      optStem = "brave-origin";
+      fileStem = "brave-origin";
+      appIdStem = "com.brave.Origin";
+      darwinStem = "Brave Origin";
+      changelogFile = "CHANGELOG_DESKTOP_ORIGIN.md";
+      # origin keeps icons un-suffixed, because the parent directory already
+      # encodes the channel.
+      iconsCarryChannelSuffix = false;
+      homepages = {
+        beta = "https://brave.com/origin/download-beta/";
+        nightly = "https://brave.com/origin/download-nightly/";
+      };
+    };
+  };
+
+  fd = flavorData.${flavor};
+
+  # Suffix used by upstream for non-stable channels.
   channelDashSuffix = if channel == "stable" then "" else "-${channel}";
   channelDotSuffix = if channel == "stable" then "" else ".${channel}";
   channelSpaceSuffix =
@@ -112,20 +150,22 @@ let
       " ${lib.toUpper (lib.substring 0 1 channel)}${lib.substring 1 (-1) channel}";
 
   # /opt/brave.com/<optName>/
-  optName = "brave" + channelDashSuffix;
+  optName = fd.optStem + channelDashSuffix;
   # Basename used for .desktop, gnome-control-center xml and icon files.
-  fileBase = "brave-browser" + channelDashSuffix;
+  fileBase = fd.fileStem + channelDashSuffix;
   # Secondary .desktop app-id.
-  appId = "com.brave.Browser" + channelDotSuffix;
+  appId = fd.appIdStem + channelDotSuffix;
   # Upstream shell wrapper inside /opt.
   innerWrapper = fileBase;
   # macOS .app bundle name (inside the zip).
-  darwinApp = "Brave Browser" + channelSpaceSuffix;
+  darwinApp = fd.darwinStem + channelSpaceSuffix;
   # Upstream Exec= target in .desktop files (replaced with our wrapper).
-  # Stable uniquely uses "brave-browser-stable" rather than "brave-browser".
-  upstreamBin = if channel == "stable" then "brave-browser-stable" else fileBase;
-  # Upstream icon filename suffix ("_beta", "_nightly", or empty for stable).
-  iconSuffix = if channel == "stable" then "" else "_${channel}";
+  # browser-stable uniquely uses "brave-browser-stable" rather than the plain
+  # filename stem; every other combination matches `fileBase`.
+  upstreamBin =
+    if flavor == "browser" && channel == "stable" then "brave-browser-stable" else fileBase;
+  # Upstream icon filename suffix ("_beta", "_nightly", or empty).
+  iconSuffix = if fd.iconsCarryChannelSuffix && channel != "stable" then "_${channel}" else "";
 
   deps = [
     alsa-lib
@@ -324,24 +364,28 @@ stdenv.mkDerivation {
   passthru.updateScript = ./update.sh;
 
   meta = {
-    homepage =
-      {
-        stable = "https://brave.com/";
-        beta = "https://brave.com/download-beta/";
-        nightly = "https://brave.com/download-nightly/";
-      }
-      .${channel};
+    homepage = fd.homepages.${channel};
     description =
       "Privacy-oriented browser for Desktop and Laptop computers"
+      + lib.optionalString (flavor == "origin") " (Origin variant)"
       + lib.optionalString (channel != "stable") " (${channel} channel)";
     changelog =
-      "https://github.com/brave/brave-browser/blob/master/CHANGELOG_DESKTOP.md#"
+      "https://github.com/brave/brave-browser/blob/master/${fd.changelogFile}#"
       + lib.replaceStrings [ "." ] [ "" ] version;
-    longDescription = ''
-      Brave browser blocks the ads and trackers that slow you down,
-      chew up your bandwidth, and invade your privacy. Brave lets you
-      contribute to your favorite creators automatically.
-    '';
+    longDescription =
+      if flavor == "origin" then
+        ''
+          Brave Origin is a stripped-down variant of the Brave browser that
+          removes most non-privacy features (rewards, wallet, AI, etc.) while
+          keeping the core privacy, adblock and Chromium-based browsing
+          experience.
+        ''
+      else
+        ''
+          Brave browser blocks the ads and trackers that slow you down,
+          chew up your bandwidth, and invade your privacy. Brave lets you
+          contribute to your favorite creators automatically.
+        '';
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [
diff --git a/pkgs/applications/networking/browsers/brave/packages/brave-origin-beta.nix b/pkgs/applications/networking/browsers/brave/packages/brave-origin-beta.nix
new file mode 100644
index 000000000000..d9e7a71d87cd
--- /dev/null
+++ b/pkgs/applications/networking/browsers/brave/packages/brave-origin-beta.nix
@@ -0,0 +1,26 @@
+# Expression generated by update.sh; do not edit it by hand!
+rec {
+  pname = "brave-origin-beta";
+  version = "1.91.110";
+  channel = "beta";
+  flavor = "origin";
+
+  archives = {
+    aarch64-linux = {
+      url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-beta_${version}_arm64.deb";
+      hash = "sha256-5f1HK3cnVl1OlagYqN5mGFnXBlAb6vLZbUaV1G7WSh0=";
+    };
+    x86_64-linux = {
+      url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-beta_${version}_amd64.deb";
+      hash = "sha256-QLZLUDGZhwLRSFUFyj/7M4ELEJv+yG/4nga5ZFNXNN0=";
+    };
+    aarch64-darwin = {
+      url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-v${version}-darwin-arm64.zip";
+      hash = "sha256-tiIhSWlhFgtuGc+nbYRuJDzoB188z0TivWi8AlW7+7I=";
+    };
+    x86_64-darwin = {
+      url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-v${version}-darwin-x64.zip";
+      hash = "sha256-BDlPLuSAqHMa2bAZnj7zxKw5QRZoEQTO4XqwAvYWEIc=";
+    };
+  };
+}
diff --git a/pkgs/applications/networking/browsers/brave/packages/brave-origin-nightly.nix b/pkgs/applications/networking/browsers/brave/packages/brave-origin-nightly.nix
new file mode 100644
index 000000000000..29bedb7fdf9b
--- /dev/null
+++ b/pkgs/applications/networking/browsers/brave/packages/brave-origin-nightly.nix
@@ -0,0 +1,18 @@
+# Expression generated by update.sh; do not edit it by hand!
+rec {
+  pname = "brave-origin-nightly";
+  version = "1.91.111";
+  channel = "nightly";
+  flavor = "origin";
+
+  archives = {
+    aarch64-linux = {
+      url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_arm64.deb";
+      hash = "sha256-3N5KVWL5QbqKTFUpWf3cP1bareQOWwMTy1NjhYOnY6E=";
+    };
+    x86_64-linux = {
+      url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
+      hash = "sha256-rCJqw+vsuz+K1FHo6pgXgpZdgnFpurVSlmM2lAeaAzU=";
+    };
+  };
+}
diff --git a/pkgs/applications/networking/browsers/brave/update.sh b/pkgs/applications/networking/browsers/brave/update.sh
index 4894670c2c7e..3247a77f32ab 100755
--- a/pkgs/applications/networking/browsers/brave/update.sh
+++ b/pkgs/applications/networking/browsers/brave/update.sh
@@ -121,6 +121,13 @@ write_package_nix() {
   version="$(jq -r '.tag_name | ltrimstr("v")' <<<"$releaseJson")"
   echo "=> ${pname}: ${version}" >&2
 
+  # Only emit `flavor` when it deviates from the make-brave.nix default
+  # ("browser"), to keep browser-channel package.nix files tidy.
+  local flavorLine=""
+  if [[ "$pname" == brave-origin-* ]]; then
+    flavorLine='  flavor = "origin";'
+  fi
+
   local outFile="${SCRIPT_DIR}/packages/${pname}.nix"
   {
     echo '# Expression generated by update.sh; do not edit it by hand!'
@@ -129,6 +136,7 @@ write_package_nix() {
     echo "  pname = \"${pname}\";"
     echo "  version = \"${version}\";"
     echo "  channel = \"${channel}\";"
+    [[ -n "$flavorLine" ]] && echo "$flavorLine"
     echo ''
     echo '  archives = {'
     emit_archive_entry "$releaseJson" "$version" "${debStem}_\${version}_arm64.deb"      "aarch64-linux"
@@ -149,8 +157,10 @@ write_package_nix "brave" "stable" "$stableJson" "brave-browser" "brave"
 
 # pname, channel, deb stem, darwin zip stem
 channels=(
-  "brave-beta    beta    brave-browser-beta    brave"
-  "brave-nightly nightly brave-browser-nightly brave"
+  "brave-beta           beta    brave-browser-beta    brave"
+  "brave-nightly        nightly brave-browser-nightly brave"
+  "brave-origin-beta    beta    brave-origin-beta     brave-origin"
+  "brave-origin-nightly nightly brave-origin-nightly  brave-origin"
 )
 
 for entry in "${channels[@]}"; do
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 66b4157d43c5..295b3e11a70d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8809,6 +8809,8 @@ with pkgs;
     brave
     brave-beta
     brave-nightly
+    brave-origin-beta
+    brave-origin-nightly
     ;
 
   cni = callPackage ../applications/networking/cluster/cni { };
