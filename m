From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] librewolf-unwrapped: 160.0-1 -> 160.0.1-1
Date: Thu, 19 Nov 2026 06:19:09 +0000
Message-ID: <590236.patch.ff28aeb9a658@nixpkgs.nixlore.dev>
In-Reply-To: <590236@nixpkgs.nixlore.dev>
References: <590236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590236/commits/ff28aeb9a6589cd140e48a7b78010bc25c7ac717
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update
- Use librewolf upstream patch.sh script
- Adapt build-mozilla-mach to accept srcs and other options

(cherry picked from commit 4f94e37e716704383ed787b29e862c4058355335)
---
 .../build-mozilla-mach/default.nix            |  16 ++-
 .../li/librewolf-unwrapped/librewolf.nix      | 101 ++++++++----------
 .../li/librewolf-unwrapped/package.nix        |   5 +-
 pkgs/by-name/li/librewolf-unwrapped/src.json  |  10 +-
 pkgs/by-name/li/librewolf-unwrapped/src.nix   |   2 +
 5 files changed, 67 insertions(+), 67 deletions(-)

diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index 01185089be19..e2dafe02755d 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -10,9 +10,13 @@
   branding ? null,
   requireSigning ? true,
   allowAddonSideload ? false,
-  src,
+  src ? null,
+  srcs ? null,
+  sourceRoot ? null,
   unpackPhase ? null,
+  dontMakeSourcesWritable ? null,
   extraPatches ? [ ],
+  extraPostUnpack ? null,
   extraPostPatch ? "",
   extraNativeBuildInputs ? [ ],
   extraConfigureFlags ? [ ],
@@ -302,7 +306,15 @@ buildStdenv.mkDerivation {
   pname = "${pname}-unwrapped";
   version = packageVersion;
 
-  inherit src unpackPhase;
+  inherit
+    unpackPhase
+    src
+    srcs
+    dontMakeSourcesWritable
+    sourceRoot
+    ;
+
+  postUnpack = extraPostUnpack;
 
   __structuredAttrs = true;
   strictDeps = true;
diff --git a/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix b/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
index fa1fc0a17675..062cba0063e1 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
+++ b/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
@@ -6,10 +6,45 @@
 }:
 let
   src = callPackage ./src.nix { };
+  inherit (src)
+    packageVersion
+    firefoxVersion
+    firefox
+    source
+    ;
+
+  versionComponents = lib.strings.splitString "-" src.packageVersion;
+  release = builtins.elemAt versionComponents 1;
+
+  localSettingsPrefs = runCommand "local-settings.js" { } ''
+    # Import of `librewolf.cfg` file is already being done manually.
+    substitute ${source}/settings/defaults/pref/local-settings.js $out \
+      --replace-fail 'pref("general.config.filename", "librewolf.cfg");' ""
+  '';
+
+  extraPrefsFiles = [
+    "${source}/settings/librewolf.cfg"
+    localSettingsPrefs
+  ];
+
+  extraPoliciesFiles = [ "${source}/settings/distribution/policies.json" ];
 in
-rec {
+{
+  inherit packageVersion;
 
-  inherit (src) packageVersion firefox source;
+  srcs = [
+    firefox
+    source
+  ];
+
+  extraPostUnpack = ''
+    chmod -R u+w -- "${source.name}"
+    # This layout is required for the patch script to work
+    mv firefox-${firefoxVersion} ${source.name}/librewolf-${packageVersion}
+    chmod -R u+w -- "$sourceRoot"
+  '';
+
+  sourceRoot = "${source.name}/librewolf-${packageVersion}";
 
   extraConfigureFlags = [
     "--with-unsigned-addon-scopes=app,system"
@@ -28,65 +63,13 @@ rec {
   '';
 
   extraPostPatch = ''
-    while read patch_name; do
-      # Assets (`librewolf.cfg`, `local-settings.js` and `policies.json) are being
-      # applied manually with `extraPrefsFiles` and `extraPoliciesFiles`.
-      if [ "$patch_name" = "patches/lw-dir.patch" ]; then
-        continue
-      fi
-
-      echo "applying LibreWolf patch: $patch_name"
-      patch -p1 < ${source}/$patch_name
-    done <${source}/assets/patches.txt
-
-    sed -i 's/e2bc0630d2a94105a5211a3595a824f52f9031ef515080013700849887150230/633b003cb5b0157e739e9d920c7b126e544e66fe839a06f70718118818f9e5fb/g' third_party/rust/glean-core/.cargo-checksum.json
-    sed -i 's/8b28662ab15031496b495fa701f211aa336c119b99c25b522be6f396a1231891/c07441d4938b3331ea81162efc079a489c7c75c48f63b6d6741f699ab420de73/g' third_party/rust/glean-core/.cargo-checksum.json
-
-    find . -type f -name '*.yaml' -exec sed -i 's/follows_collection_enabled: false/follows_collection_enabled: true/g' {} +
-
-    rm toolkit/components/ml/content/backends/OpenAIPipeline.mjs
-    rm -rf toolkit/components/ml/vendor/openai
-
-    cp -r ${source}/themes/browser .
-    cp ${source}/assets/icons/* browser/themes/shared/icons/
-    cp ${source}/assets/search-config-v2.json services/settings/dumps/main/search-config-v2.json
-    cp ${source}/assets/search-config-icons.json services/settings/dumps/main/search-config-icons.json
-    cp ${source}/assets/2c4b8834-030c-4097-a887-c7506689095c services/settings/dumps/main/search-config-icons
-    cp ${source}/assets/2c4b8834-030c-4097-a887-c7506689095c.meta.json services/settings/dumps/main/search-config-icons
-    cp ${source}/assets/marsigner.der toolkit/mozapps/update/updater/release_primary.der
-    cp ${source}/assets/marsigner2.der toolkit/mozapps/update/updater/release_secondary.der
-    sed -i '/MOZ_SERVICES_HEALTHREPORT/ s/True/False/' browser/moz.configure
-
-    cp ${source}/patches/pref-pane/category-librewolf.svg browser/themes/shared/preferences
-    cp ${source}/patches/pref-pane/librewolf.css browser/themes/shared/preferences
-    cp ${source}/patches/pref-pane/librewolf.inc.xhtml browser/components/preferences
-    cp ${source}/patches/pref-pane/librewolf.js browser/components/preferences
-
-    # override firefox version
-    echo "${firefox.version}" > browser/config/version.txt
-    echo "${packageVersion}" > browser/config/version_display.txt
-
-    echo "patching appstrings.properties"
-    find . -path '*/appstrings.properties' -exec sed -i s/Firefox/LibreWolf/ {} \;
-
-    for fn in $(find "${source}/l10n/en-US/browser" -type f -name '*.inc.*'); do
-      target_fn=$(echo "$fn" | sed "s,${source}/l10n/en-US/browser,browser/locales/en-US," | sed "s,\.inc,,")
-      cat "$fn" >> "$target_fn"
-    done
-  '';
-
-  localSettingsPrefs = runCommand "local-settings.js" { } ''
-    # Import of `librewolf.cfg` file is already being done manually.
-    substitute ${source}/settings/defaults/pref/local-settings.js $out \
-      --replace-fail 'pref("general.config.filename", "librewolf.cfg");' ""
+    patchShebangs --build ../scripts
+    SKIP_FETCHING_LOCALES=1 ../scripts/patch.sh ${firefoxVersion} ${release}
+    # We set the parameters in build-mozilla-mach instead
+    rm mozconfig
   '';
 
-  extraPrefsFiles = [
-    "${source}/settings/librewolf.cfg"
-    localSettingsPrefs
-  ];
-
-  extraPoliciesFiles = [ "${source}/settings/distribution/policies.json" ];
+  inherit localSettingsPrefs extraPrefsFiles extraPoliciesFiles;
 
   extraPassthru = {
     librewolf = {
diff --git a/pkgs/by-name/li/librewolf-unwrapped/package.nix b/pkgs/by-name/li/librewolf-unwrapped/package.nix
index 8616031386ac..7d1b1f5aaa09 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-unwrapped/package.nix
@@ -14,15 +14,18 @@ in
   applicationName = "LibreWolf";
   binaryName = "librewolf";
   version = librewolf-src.packageVersion;
-  src = librewolf-src.firefox;
   requireSigning = false;
   allowAddonSideload = true;
   branding = "browser/branding/librewolf";
+  dontMakeSourcesWritable = true;
   inherit (librewolf-src)
+    extraPostUnpack
     extraConfigureFlags
     extraPreConfigure
     extraPostPatch
     extraPassthru
+    srcs
+    sourceRoot
     ;
 
   meta = {
diff --git a/pkgs/by-name/li/librewolf-unwrapped/src.json b/pkgs/by-name/li/librewolf-unwrapped/src.json
index 99c89396ae0f..ae32bfa33884 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/src.json
+++ b/pkgs/by-name/li/librewolf-unwrapped/src.json
@@ -1,11 +1,11 @@
 {
-  "packageVersion": "160.0-1",
+  "packageVersion": "160.0.1-1",
   "source": {
-    "rev": "160.0-1",
-    "hash": "sha256-uejUKUQkIT2RC7sQaCumfS44HBT9uj9mofGEQXGG6OY="
+    "rev": "160.0.1-1",
+    "hash": "sha256-X4y/QfhPrWxHt9GR12gFxFfgKgnAT3r5ArQl227t2DA="
   },
   "firefox": {
-    "version": "160.0",
-    "hash": "sha512-kgmmLeHug/4FdQt3pDnciSgOv3OLUlfYSvGh+vL0u/UFVY/qwSbnEDPI3hpIJlcXwDQa9OhVE05Z0bS1ud2CDw=="
+    "version": "160.0.1",
+    "hash": "sha512-56JyuFrvlhC56D17k0rhrAQaS7LuxEnmZxM2+YwJhtXPk+V+/CM3HzZlsOf6G8n/dEjp2r3A2WrKBYn9rs6jcA=="
   }
 }
diff --git a/pkgs/by-name/li/librewolf-unwrapped/src.nix b/pkgs/by-name/li/librewolf-unwrapped/src.nix
index 44102c80fff4..2d95c207ce98 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/src.nix
+++ b/pkgs/by-name/li/librewolf-unwrapped/src.nix
@@ -22,4 +22,6 @@ in
       url = "mirror://mozilla/firefox/releases/${src.firefox.version}/source/firefox-${src.firefox.version}.source.tar.xz";
     }
   );
+
+  firefoxVersion = src.firefox.version;
 }
