From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] librewolf: move to by-name
Date: Mon, 09 Feb 2026 10:42:16 +0000
Message-ID: <488690.patch.cb2789bcbd09@nixpkgs.nixlore.dev>
In-Reply-To: <488690@nixpkgs.nixlore.dev>
References: <488690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488690/commits/cb2789bcbd090c29fb49be86f0d6559cb8fee61b
X-GitHub-Login: felix-hedenstrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cd54639772608b0ce123683aedb5345c613aa535)
---
 ci/OWNERS                                     |  1 -
 .../networking/browsers/librewolf/default.nix | 54 -------------
 .../browsers/librewolf/librewolf.nix          | 59 --------------
 .../networking/browsers/librewolf/src.json    | 11 ---
 .../networking/browsers/librewolf/src.nix     | 26 ------
 .../networking/browsers/librewolf/update.nix  | 81 -------------------
 .../li/librewolf-unwrapped/librewolf.nix      | 59 ++++++++++++++
 .../li/librewolf-unwrapped/package.nix        | 53 ++++++++++++
 pkgs/by-name/li/librewolf-unwrapped/src.json  | 11 +++
 pkgs/by-name/li/librewolf-unwrapped/src.nix   | 26 ++++++
 .../by-name/li/librewolf-unwrapped/update.nix | 81 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 10 ---
 12 files changed, 230 insertions(+), 242 deletions(-)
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
index ea5cbc9e9daa..ec554b91113b 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -245,7 +245,6 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @NixOS/nix-team @raitobeza
 /pkgs/applications/networking/browsers/firefox/update.nix
 /pkgs/applications/networking/browsers/firefox/packages/firefox.nix @mweinelt
 /pkgs/applications/networking/browsers/firefox/packages/firefox-esr-*.nix @mweinelt
-/pkgs/applications/networking/browsers/librewolf @squalus @DominicWrege @fpletz @LordGrimmauld
 /pkgs/applications/networking/browsers/chromium @emilylange @networkException
 /nixos/tests/chromium.nix @emilylange @networkException
 
diff --git a/pkgs/applications/networking/browsers/librewolf/default.nix b/pkgs/applications/networking/browsers/librewolf/default.nix
deleted file mode 100644
index 0afe9f91657a..000000000000
--- a/pkgs/applications/networking/browsers/librewolf/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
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
-      grimmauld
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
index 4d1c9d1380f4..000000000000
--- a/pkgs/applications/networking/browsers/librewolf/src.json
+++ /dev/null
@@ -1,11 +0,0 @@
-{
-  "packageVersion": "147.0.3-2",
-  "source": {
-    "rev": "147.0.3-2",
-    "hash": "sha256-Gnsk+dY0B0j/0npy//y/UItKvPrI9HELrH86x0QklBk="
-  },
-  "firefox": {
-    "version": "147.0.3",
-    "hash": "sha512-N+OcR9aU7M3Ku32KCkz+GwKGCpf2BGU/Nkxg9OmHlv/H8carUSJrLlA0pLSAXMxuw5g/DYMMnzZpLfLsJhJz2Q=="
-  }
-}
diff --git a/pkgs/applications/networking/browsers/librewolf/src.nix b/pkgs/applications/networking/browsers/librewolf/src.nix
deleted file mode 100644
index da05c980e09b..000000000000
--- a/pkgs/applications/networking/browsers/librewolf/src.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  fetchurl,
-  fetchFromGitea,
-}:
-let
-  src = lib.importJSON ./src.json;
-in
-{
-  inherit (src) packageVersion;
-  source = fetchFromGitea (
-    src.source
-    // {
-      domain = "codeberg.org";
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
index 000000000000..047af6d1bb6a
--- /dev/null
+++ b/pkgs/by-name/li/librewolf-unwrapped/package.nix
@@ -0,0 +1,53 @@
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
+      grimmauld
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
index 000000000000..4d1c9d1380f4
--- /dev/null
+++ b/pkgs/by-name/li/librewolf-unwrapped/src.json
@@ -0,0 +1,11 @@
+{
+  "packageVersion": "147.0.3-2",
+  "source": {
+    "rev": "147.0.3-2",
+    "hash": "sha256-Gnsk+dY0B0j/0npy//y/UItKvPrI9HELrH86x0QklBk="
+  },
+  "firefox": {
+    "version": "147.0.3",
+    "hash": "sha512-N+OcR9aU7M3Ku32KCkz+GwKGCpf2BGU/Nkxg9OmHlv/H8carUSJrLlA0pLSAXMxuw5g/DYMMnzZpLfLsJhJz2Q=="
+  }
+}
diff --git a/pkgs/by-name/li/librewolf-unwrapped/src.nix b/pkgs/by-name/li/librewolf-unwrapped/src.nix
new file mode 100644
index 000000000000..da05c980e09b
--- /dev/null
+++ b/pkgs/by-name/li/librewolf-unwrapped/src.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchurl,
+  fetchFromGitea,
+}:
+let
+  src = lib.importJSON ./src.json;
+in
+{
+  inherit (src) packageVersion;
+  source = fetchFromGitea (
+    src.source
+    // {
+      domain = "codeberg.org";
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
index 3fa4a3af4a09..91008b59c94e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11056,16 +11056,6 @@ with pkgs;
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
