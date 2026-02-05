From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf: move to by-name
Date: Thu, 05 Feb 2026 16:54:46 +0000
Message-ID: <487347.patch.cd5463977260@nixpkgs.nixlore.dev>
In-Reply-To: <487347@nixpkgs.nixlore.dev>
References: <487347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487347/commits/cd54639772608b0ce123683aedb5345c613aa535
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS                                     |  1 -
 .../networking/browsers/librewolf/default.nix | 53 ------------
 .../browsers/librewolf/librewolf.nix          | 59 --------------
 .../networking/browsers/librewolf/src.json    | 11 ---
 .../networking/browsers/librewolf/src.nix     | 25 ------
 .../networking/browsers/librewolf/update.nix  | 81 -------------------
 .../li/librewolf-unwrapped/librewolf.nix      | 59 ++++++++++++++
 .../li/librewolf-unwrapped/package.nix        | 52 ++++++++++++
 pkgs/by-name/li/librewolf-unwrapped/src.json  | 11 +++
 pkgs/by-name/li/librewolf-unwrapped/src.nix   | 25 ++++++
 .../by-name/li/librewolf-unwrapped/update.nix | 81 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 10 ---
 12 files changed, 228 insertions(+), 240 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/librewolf/default.nix
 delete mode 100644 pkgs/applications/networking/browsers/librewolf/librewolf.nix
 delete mode 100644 pkgs/applications/networking/browsers/librewolf/src.json
 delete mode 100644 pkgs/applications/networking/browsers/librewolf/src.nix
 delete mode 100644 pkgs/applications/networking/browsers/librewolf/update.nix
 create mode 100644 pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
 create mode 100644 pkgs/by-name/li/librewolf-unwrapped/package.nix
 create mode 100644 pkgs/by-name/li/librewolf-unwrapped/src.json
 create mode 100644 pkgs/by-name/li/librewolf-unwrapped/src.nix
 create mode 100644 pkgs/by-name/li/librewolf-unwrapped/update.nix

diff --git a/ci/OWNERS b/ci/OWNERS
index 4e8cc28e50fe..8a52e846aafd 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -247,7 +247,6 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @Artturin @Ericson2314 @lo
 /pkgs/applications/networking/browsers/firefox/update.nix
 /pkgs/applications/networking/browsers/firefox/packages/firefox.nix @mweinelt
 /pkgs/applications/networking/browsers/firefox/packages/firefox-esr-*.nix @mweinelt
-/pkgs/applications/networking/browsers/librewolf @squalus @DominicWrege @fpletz
 /pkgs/applications/networking/browsers/chromium @emilylange @networkException
 /nixos/tests/chromium.nix @emilylange @networkException
 
diff --git a/pkgs/applications/networking/browsers/librewolf/default.nix b/pkgs/applications/networking/browsers/librewolf/default.nix
deleted file mode 100644
index ccb39de0dc8d..000000000000
--- a/pkgs/applications/networking/browsers/librewolf/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  stdenv,
-  lib,
-  callPackage,
-  buildMozillaMach,
-  nixosTests,
-}:
-
-let
-  librewolf-src = callPackage ./librewolf.nix { };
-in
-(buildMozillaMach {
-  pname = "librewolf";
-  applicationName = "LibreWolf";
-  binaryName = "librewolf";
-  version = librewolf-src.packageVersion;
-  src = librewolf-src.firefox;
-  requireSigning = false;
-  allowAddonSideload = true;
-  branding = "browser/branding/librewolf";
-  inherit (librewolf-src)
-    extraConfigureFlags
-    extraPatches
-    extraPostPatch
-    extraPassthru
-    ;
-
-  meta = {
-    description = "Fork of Firefox, focused on privacy, security and freedom";
-    homepage = "https://librewolf.net/";
-    maintainers = with lib.maintainers; [
-      # Also update ci/OWNERS entry when changing maintainers
-      squalus
-      dwrege
-      fpletz
-    ];
-    platforms = lib.platforms.unix;
-    broken = stdenv.buildPlatform.is32bit;
-    # since Firefox 60, build on 32-bit platforms fails with "out of memory".
-    # not in `badPlatforms` because cross-compilation on 64-bit machine might work.
-    maxSilent = 14400; # 4h, double the default of 7200s (c.f. #129212, #129115)
-    license = lib.licenses.mpl20;
-    mainProgram = "librewolf";
-  };
-  tests = { inherit (nixosTests) librewolf; };
-  updateScript = callPackage ./update.nix {
-    attrPath = "librewolf-unwrapped";
-  };
-}).override
-  {
-    crashreporterSupport = false;
-    enableOfficialBranding = false;
-  }
diff --git a/pkgs/applications/networking/browsers/librewolf/librewolf.nix b/pkgs/applications/networking/browsers/librewolf/librewolf.nix
deleted file mode 100644
index 2a964bb1ab76..000000000000
--- a/pkgs/applications/networking/browsers/librewolf/librewolf.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{ callPackage }:
-let
-  src = callPackage ./src.nix { };
-in
-rec {
-
-  inherit (src) packageVersion firefox source;
-
-  extraPatches = [ "${source}/patches/pref-pane/pref-pane-small.patch" ];
-
-  extraConfigureFlags = [
-    "--with-unsigned-addon-scopes=app,system"
-    "--disable-default-browser-agent"
-    # Flags based on discussion in https://github.com/NixOS/nixpkgs/issues/482250
-    "--disable-debug"
-    "--disable-debug-symbols"
-    "--enable-lto=thin,cross"
-  ];
-
-  extraPostPatch = ''
-    while read patch_name; do
-      echo "applying LibreWolf patch: $patch_name"
-      patch -p1 < ${source}/$patch_name
-    done <${source}/assets/patches.txt
-
-    cp -r ${source}/themes/browser .
-    cp ${source}/assets/search-config.json services/settings/dumps/main/search-config.json
-    sed -i '/MOZ_SERVICES_HEALTHREPORT/ s/True/False/' browser/moz.configure
-
-    cp ${source}/patches/pref-pane/category-librewolf.svg browser/themes/shared/preferences
-    cp ${source}/patches/pref-pane/librewolf.css browser/themes/shared/preferences
-    cp ${source}/patches/pref-pane/librewolf.inc.xhtml browser/components/preferences
-    cp ${source}/patches/pref-pane/librewolf.js browser/components/preferences
-
-    # override firefox version
-    for fn in browser/config/version.txt browser/config/version_display.txt; do
-      echo "${packageVersion}" > "$fn"
-    done
-
-    echo "patching appstrings.properties"
-    find . -path '*/appstrings.properties' -exec sed -i s/Firefox/LibreWolf/ {} \;
-
-    for fn in $(find "${source}/l10n/en-US/browser" -type f -name '*.inc.ftl'); do
-      target_fn=$(echo "$fn" | sed "s,${source}/l10n,browser/locales," | sed "s,\.inc\.ftl$,.ftl,")
-      cat "$fn" >> "$target_fn"
-    done
-  '';
-
-  extraPrefsFiles = [ "${source}/settings/librewolf.cfg" ];
-
-  extraPoliciesFiles = [ "${source}/settings/distribution/policies.json" ];
-
-  extraPassthru = {
-    librewolf = {
-      inherit src extraPatches;
-    };
-    inherit extraPrefsFiles extraPoliciesFiles;
-  };
-}
diff --git a/pkgs/applications/networking/browsers/librewolf/src.json b/pkgs/applications/networking/browsers/librewolf/src.json
deleted file mode 100644
index 4be25a0c8d30..000000000000
--- a/pkgs/applications/networking/browsers/librewolf/src.json
+++ /dev/null
@@ -1,11 +0,0 @@
-{
-  "packageVersion": "147.0.1-3",
-  "source": {
-    "rev": "147.0.1-3",
-    "hash": "sha256-0BeC3zlL5cvnpTaPnKn26lT1XlvqBQuMc4rauNbeIIk="
-  },
-  "firefox": {
-    "version": "147.0.1",
-    "hash": "sha512-8eG8SGRRJU8zsAD7RRP9lIpaboSEGYDudnxC0ybhhW9EqEN8j9v/LLNNF3/qKxkH/Nct0zvOw/Bt242IFRhTqA=="
-  }
-}
diff --git a/pkgs/applications/networking/browsers/librewolf/src.nix b/pkgs/applications/networking/browsers/librewolf/src.nix
deleted file mode 100644
index fd8e8a7656bc..000000000000
--- a/pkgs/applications/networking/browsers/librewolf/src.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  lib,
-  fetchurl,
-  fetchFromCodeberg,
-}:
-let
-  src = lib.importJSON ./src.json;
-in
-{
-  inherit (src) packageVersion;
-  source = fetchFromCodeberg (
-    src.source
-    // {
-      owner = "librewolf";
-      repo = "source";
-      fetchSubmodules = true;
-    }
-  );
-  firefox = fetchurl (
-    src.firefox
-    // {
-      url = "mirror://mozilla/firefox/releases/${src.firefox.version}/source/firefox-${src.firefox.version}.source.tar.xz";
-    }
-  );
-}
diff --git a/pkgs/applications/networking/browsers/librewolf/update.nix b/pkgs/applications/networking/browsers/librewolf/update.nix
deleted file mode 100644
index 8833c2bcf1db..000000000000
--- a/pkgs/applications/networking/browsers/librewolf/update.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-# how to use
-# nix-update -u librewolf-unwrapped
-{
-  writeScript,
-  lib,
-  coreutils,
-  gnused,
-  gnugrep,
-  curl,
-  gnupg,
-  jq,
-  nix-prefetch-git,
-  moreutils,
-  runtimeShell,
-  nix,
-  ...
-}:
-
-writeScript "update-librewolf" ''
-  #!${runtimeShell}
-  PATH=${
-    lib.makeBinPath [
-      coreutils
-      curl
-      gnugrep
-      gnupg
-      gnused
-      jq
-      moreutils
-      nix-prefetch-git
-      nix
-    ]
-  }
-  set -euo pipefail
-
-  latestTag=$(curl "https://codeberg.org/api/v1/repos/librewolf/source/tags?page=1&limit=1" | jq -r .[0].name)
-  echo "latestTag=$latestTag"
-
-  srcJson=pkgs/applications/networking/browsers/librewolf/src.json
-  localRev=$(jq -r .source.rev < $srcJson)
-  echo "localRev=$localRev"
-
-  if [ "$localRev" == "$latestTag" ]; then
-    exit 0
-  fi
-
-  prefetchOut=$(mktemp)
-  repoUrl=https://codeberg.org/librewolf/source.git
-  nix-prefetch-git $repoUrl --quiet --rev $latestTag --fetch-submodules > $prefetchOut
-  srcDir=$(jq -r .path < $prefetchOut)
-  srcHash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(jq -r .sha256 < $prefetchOut))
-
-  ffVersion=$(<$srcDir/version)
-  lwRelease=$(<$srcDir/release)
-  lwVersion="$ffVersion-$lwRelease"
-  echo "lwVersion=$lwVersion"
-  echo "ffVersion=$ffVersion"
-  if [ "$lwVersion" != "$latestTag" ]; then
-    echo "error: Tag name does not match the computed LibreWolf version"
-    exit 1
-  fi
-
-  HOME=$(mktemp -d)
-  export GNUPGHOME=$(mktemp -d)
-  gpg --receive-keys 14F26682D0916CDD81E37B6D61B7B526D98F0353
-
-  mozillaUrl=https://archive.mozilla.org/pub/firefox/releases/
-
-  curl --silent --show-error -o "$HOME"/shasums "$mozillaUrl$ffVersion/SHA512SUMS"
-  curl --silent --show-error -o "$HOME"/shasums.asc "$mozillaUrl$ffVersion/SHA512SUMS.asc"
-  gpgv --keyring="$GNUPGHOME"/pubring.kbx "$HOME"/shasums.asc "$HOME"/shasums
-
-  ffHash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha512 $(grep '\.source\.tar\.xz$' "$HOME"/shasums | grep '^[^ ]*' -o))
-  echo "ffHash=$ffHash"
-
-  jq ".source.rev = \"$latestTag\"" $srcJson | sponge $srcJson
-  jq ".source.hash = \"$srcHash\"" $srcJson | sponge $srcJson
-  jq ".firefox.version = \"$ffVersion\"" $srcJson | sponge $srcJson
-  jq ".firefox.hash = \"$ffHash\"" $srcJson | sponge $srcJson
-  jq ".packageVersion = \"$lwVersion\"" $srcJson | sponge $srcJson
-''
diff --git a/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix b/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
new file mode 100644
index 000000000000..2a964bb1ab76
--- /dev/null
+++ b/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
@@ -0,0 +1,59 @@
+{ callPackage }:
+let
+  src = callPackage ./src.nix { };
+in
+rec {
+
+  inherit (src) packageVersion firefox source;
+
+  extraPatches = [ "${source}/patches/pref-pane/pref-pane-small.patch" ];
+
+  extraConfigureFlags = [
+    "--with-unsigned-addon-scopes=app,system"
+    "--disable-default-browser-agent"
+    # Flags based on discussion in https://github.com/NixOS/nixpkgs/issues/482250
+    "--disable-debug"
+    "--disable-debug-symbols"
+    "--enable-lto=thin,cross"
+  ];
+
+  extraPostPatch = ''
+    while read patch_name; do
+      echo "applying LibreWolf patch: $patch_name"
+      patch -p1 < ${source}/$patch_name
+    done <${source}/assets/patches.txt
+
+    cp -r ${source}/themes/browser .
+    cp ${source}/assets/search-config.json services/settings/dumps/main/search-config.json
+    sed -i '/MOZ_SERVICES_HEALTHREPORT/ s/True/False/' browser/moz.configure
+
+    cp ${source}/patches/pref-pane/category-librewolf.svg browser/themes/shared/preferences
+    cp ${source}/patches/pref-pane/librewolf.css browser/themes/shared/preferences
+    cp ${source}/patches/pref-pane/librewolf.inc.xhtml browser/components/preferences
+    cp ${source}/patches/pref-pane/librewolf.js browser/components/preferences
+
+    # override firefox version
+    for fn in browser/config/version.txt browser/config/version_display.txt; do
+      echo "${packageVersion}" > "$fn"
+    done
+
+    echo "patching appstrings.properties"
+    find . -path '*/appstrings.properties' -exec sed -i s/Firefox/LibreWolf/ {} \;
+
+    for fn in $(find "${source}/l10n/en-US/browser" -type f -name '*.inc.ftl'); do
+      target_fn=$(echo "$fn" | sed "s,${source}/l10n,browser/locales," | sed "s,\.inc\.ftl$,.ftl,")
+      cat "$fn" >> "$target_fn"
+    done
+  '';
+
+  extraPrefsFiles = [ "${source}/settings/librewolf.cfg" ];
+
+  extraPoliciesFiles = [ "${source}/settings/distribution/policies.json" ];
+
+  extraPassthru = {
+    librewolf = {
+      inherit src extraPatches;
+    };
+    inherit extraPrefsFiles extraPoliciesFiles;
+  };
+}
diff --git a/pkgs/by-name/li/librewolf-unwrapped/package.nix b/pkgs/by-name/li/librewolf-unwrapped/package.nix
new file mode 100644
index 000000000000..e8ca16d5a5c1
--- /dev/null
+++ b/pkgs/by-name/li/librewolf-unwrapped/package.nix
@@ -0,0 +1,52 @@
+{
+  stdenv,
+  lib,
+  callPackage,
+  buildMozillaMach,
+  nixosTests,
+}:
+
+let
+  librewolf-src = callPackage ./librewolf.nix { };
+in
+(buildMozillaMach {
+  pname = "librewolf";
+  applicationName = "LibreWolf";
+  binaryName = "librewolf";
+  version = librewolf-src.packageVersion;
+  src = librewolf-src.firefox;
+  requireSigning = false;
+  allowAddonSideload = true;
+  branding = "browser/branding/librewolf";
+  inherit (librewolf-src)
+    extraConfigureFlags
+    extraPatches
+    extraPostPatch
+    extraPassthru
+    ;
+
+  meta = {
+    description = "Fork of Firefox, focused on privacy, security and freedom";
+    homepage = "https://librewolf.net/";
+    maintainers = with lib.maintainers; [
+      squalus
+      dwrege
+      fpletz
+    ];
+    platforms = lib.platforms.unix;
+    broken = stdenv.buildPlatform.is32bit;
+    # since Firefox 60, build on 32-bit platforms fails with "out of memory".
+    # not in `badPlatforms` because cross-compilation on 64-bit machine might work.
+    maxSilent = 14400; # 4h, double the default of 7200s (c.f. #129212, #129115)
+    license = lib.licenses.mpl20;
+    mainProgram = "librewolf";
+  };
+  tests = { inherit (nixosTests) librewolf; };
+  updateScript = callPackage ./update.nix {
+    attrPath = "librewolf-unwrapped";
+  };
+}).override
+  {
+    crashreporterSupport = false;
+    enableOfficialBranding = false;
+  }
diff --git a/pkgs/by-name/li/librewolf-unwrapped/src.json b/pkgs/by-name/li/librewolf-unwrapped/src.json
new file mode 100644
index 000000000000..4be25a0c8d30
--- /dev/null
+++ b/pkgs/by-name/li/librewolf-unwrapped/src.json
@@ -0,0 +1,11 @@
+{
+  "packageVersion": "147.0.1-3",
+  "source": {
+    "rev": "147.0.1-3",
+    "hash": "sha256-0BeC3zlL5cvnpTaPnKn26lT1XlvqBQuMc4rauNbeIIk="
+  },
+  "firefox": {
+    "version": "147.0.1",
+    "hash": "sha512-8eG8SGRRJU8zsAD7RRP9lIpaboSEGYDudnxC0ybhhW9EqEN8j9v/LLNNF3/qKxkH/Nct0zvOw/Bt242IFRhTqA=="
+  }
+}
diff --git a/pkgs/by-name/li/librewolf-unwrapped/src.nix b/pkgs/by-name/li/librewolf-unwrapped/src.nix
new file mode 100644
index 000000000000..fd8e8a7656bc
--- /dev/null
+++ b/pkgs/by-name/li/librewolf-unwrapped/src.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchurl,
+  fetchFromCodeberg,
+}:
+let
+  src = lib.importJSON ./src.json;
+in
+{
+  inherit (src) packageVersion;
+  source = fetchFromCodeberg (
+    src.source
+    // {
+      owner = "librewolf";
+      repo = "source";
+      fetchSubmodules = true;
+    }
+  );
+  firefox = fetchurl (
+    src.firefox
+    // {
+      url = "mirror://mozilla/firefox/releases/${src.firefox.version}/source/firefox-${src.firefox.version}.source.tar.xz";
+    }
+  );
+}
diff --git a/pkgs/by-name/li/librewolf-unwrapped/update.nix b/pkgs/by-name/li/librewolf-unwrapped/update.nix
new file mode 100644
index 000000000000..db09200e5520
--- /dev/null
+++ b/pkgs/by-name/li/librewolf-unwrapped/update.nix
@@ -0,0 +1,81 @@
+# how to use
+# nix-update -u librewolf-unwrapped
+{
+  writeScript,
+  lib,
+  coreutils,
+  gnused,
+  gnugrep,
+  curl,
+  gnupg,
+  jq,
+  nix-prefetch-git,
+  moreutils,
+  runtimeShell,
+  nix,
+  ...
+}:
+
+writeScript "update-librewolf" ''
+  #!${runtimeShell}
+  PATH=${
+    lib.makeBinPath [
+      coreutils
+      curl
+      gnugrep
+      gnupg
+      gnused
+      jq
+      moreutils
+      nix-prefetch-git
+      nix
+    ]
+  }
+  set -euo pipefail
+
+  latestTag=$(curl "https://codeberg.org/api/v1/repos/librewolf/source/tags?page=1&limit=1" | jq -r .[0].name)
+  echo "latestTag=$latestTag"
+
+  srcJson=pkgs/by-name/li/librewolf-unwrapped/src.json
+  localRev=$(jq -r .source.rev < $srcJson)
+  echo "localRev=$localRev"
+
+  if [ "$localRev" == "$latestTag" ]; then
+    exit 0
+  fi
+
+  prefetchOut=$(mktemp)
+  repoUrl=https://codeberg.org/librewolf/source.git
+  nix-prefetch-git $repoUrl --quiet --rev $latestTag --fetch-submodules > $prefetchOut
+  srcDir=$(jq -r .path < $prefetchOut)
+  srcHash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(jq -r .sha256 < $prefetchOut))
+
+  ffVersion=$(<$srcDir/version)
+  lwRelease=$(<$srcDir/release)
+  lwVersion="$ffVersion-$lwRelease"
+  echo "lwVersion=$lwVersion"
+  echo "ffVersion=$ffVersion"
+  if [ "$lwVersion" != "$latestTag" ]; then
+    echo "error: Tag name does not match the computed LibreWolf version"
+    exit 1
+  fi
+
+  HOME=$(mktemp -d)
+  export GNUPGHOME=$(mktemp -d)
+  gpg --receive-keys 14F26682D0916CDD81E37B6D61B7B526D98F0353
+
+  mozillaUrl=https://archive.mozilla.org/pub/firefox/releases/
+
+  curl --silent --show-error -o "$HOME"/shasums "$mozillaUrl$ffVersion/SHA512SUMS"
+  curl --silent --show-error -o "$HOME"/shasums.asc "$mozillaUrl$ffVersion/SHA512SUMS.asc"
+  gpgv --keyring="$GNUPGHOME"/pubring.kbx "$HOME"/shasums.asc "$HOME"/shasums
+
+  ffHash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha512 $(grep '\.source\.tar\.xz$' "$HOME"/shasums | grep '^[^ ]*' -o))
+  echo "ffHash=$ffHash"
+
+  jq ".source.rev = \"$latestTag\"" $srcJson | sponge $srcJson
+  jq ".source.hash = \"$srcHash\"" $srcJson | sponge $srcJson
+  jq ".firefox.version = \"$ffVersion\"" $srcJson | sponge $srcJson
+  jq ".firefox.hash = \"$ffHash\"" $srcJson | sponge $srcJson
+  jq ".packageVersion = \"$lwVersion\"" $srcJson | sponge $srcJson
+''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 78cc0f997b23..8331bd8c39bf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10011,16 +10011,6 @@ with pkgs;
     pname = "firefox-bin";
   };
 
-  librewolf-unwrapped = import ../applications/networking/browsers/librewolf {
-    inherit
-      stdenv
-      lib
-      callPackage
-      buildMozillaMach
-      nixosTests
-      ;
-  };
-
   librewolf = wrapFirefox librewolf-unwrapped {
     inherit (librewolf-unwrapped) extraPrefsFiles extraPoliciesFiles;
     libName = "librewolf";
