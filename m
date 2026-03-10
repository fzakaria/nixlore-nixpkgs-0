From: "ashisgreat22" <dev@ashisgreat.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] helium: add helium-linux patches and use browser name for metadata
Date: Tue, 10 Mar 2026 15:58:10 +0000
Message-ID: <498572.patch.25855500341b@nixpkgs.nixlore.dev>
In-Reply-To: <498572@nixpkgs.nixlore.dev>
References: <498572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498572/commits/25855500341b165a915850e678331608e51dbdec
X-GitHub-Login: lveneris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Tyler J. Russell <tyler@kludgecs.com>
Signed-off-by: Tyler J. Russell <tyler@kludgecs.com>
---
 .../networking/browsers/chromium/browser.nix  | 39 +++++++++++++------
 .../networking/browsers/chromium/common.nix   | 22 +++++++++--
 .../networking/browsers/chromium/default.nix  | 30 ++++++++++----
 .../networking/browsers/chromium/info.json    |  6 ++-
 .../chromium/variants/helium/default.nix      | 22 ++++++-----
 5 files changed, 84 insertions(+), 35 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/browser.nix b/pkgs/applications/networking/browsers/chromium/browser.nix
index 698fc825cd66..306cc9761aa3 100644
--- a/pkgs/applications/networking/browsers/chromium/browser.nix
+++ b/pkgs/applications/networking/browsers/chromium/browser.nix
@@ -6,9 +6,16 @@
   variant,
 }:
 
+let
+  browserName = if variant == "helium" then "helium" else "chromium";
+  buildBinaryName = if variant == "helium" then "helium" else "chrome";
+  crashpadBinaryName =
+    if variant == "helium" then "helium_crashpad_handler" else "chrome_crashpad_handler";
+in
+
 mkChromiumDerivation (base: rec {
   name = "chromium-browser";
-  packageName = "chromium";
+  packageName = browserName;
   buildTargets = [
     "chrome_sandbox"
     "chrome"
@@ -28,8 +35,16 @@ mkChromiumDerivation (base: rec {
     cp -v "$buildPath/vk_swiftshader_icd.json" "$libExecPath/"
     cp -v "$buildPath/icudtl.dat" "$libExecPath/"
     cp -vLR "$buildPath/locales" "$buildPath/resources" "$libExecPath/"
-    cp -v "$buildPath/chrome_crashpad_handler" "$libExecPath/"
-    cp -v "$buildPath/chrome" "$libExecPath/$packageName"
+    if [ -f "$buildPath/${crashpadBinaryName}" ]; then
+      cp -v "$buildPath/${crashpadBinaryName}" "$libExecPath/"
+    else
+      cat > "$libExecPath/${crashpadBinaryName}" << 'HELIUM_CRASHPAD_STUB'
+    #!/bin/sh
+    exit 0
+    HELIUM_CRASHPAD_STUB
+      chmod +x "$libExecPath/${crashpadBinaryName}"
+    fi
+    cp -v "$buildPath/${buildBinaryName}" "$libExecPath/$packageName"
 
     # Swiftshader
     # See https://stackoverflow.com/a/4264351/263061 for the find invocation.
@@ -59,24 +74,24 @@ mkChromiumDerivation (base: rec {
 
     # Install Desktop Entry
     install -D chrome/installer/linux/common/desktop.template \
-      $out/share/applications/chromium-browser.desktop
+      $out/share/applications/${browserName}-browser.desktop
 
-    substituteInPlace $out/share/applications/chromium-browser.desktop \
-      --replace-fail "@@MENUNAME" "Chromium" \
+    substituteInPlace $out/share/applications/${browserName}-browser.desktop \
+      --replace-fail "@@MENUNAME" "${lib.toSentenceCase browserName}" \
+      --replace-fail "/usr/bin/@@usr_bin_symlink_name" "${browserName}" \
       --replace-fail "${
         if chromiumVersionAtLeast "154" then "@@desktop_icon" else "@@PACKAGE"
-      }" "chromium" \
+      }" "${browserName}" \
       --replace-fail "${
         if chromiumVersionAtLeast "154" then "@@desktop_exec" else "/usr/bin/@@usr_bin_symlink_name"
-      }" "chromium" \
+      }" "${browserName}" \
       --replace-fail "@@uri_scheme" "x-scheme-handler/chromium;" \
-      --replace-fail "@@startup_wm_class" "chromium-browser" \
+      --replace-fail "@@startup_wm_class" "${browserName}-browser" \
       --replace-fail "@@extra_desktop_entries" ""
-
   ''
   + ''
-    if grep -F '@@' $out/share/applications/chromium-browser.desktop ; then
-      echo "error: chromium-browser.desktop contains unsubstituted placeholders" >&2
+    if grep -F '@@' $out/share/applications/${browserName}-browser.desktop ; then
+      echo "error: ${browserName}-browser.desktop contains unsubstituted placeholders" >&2
       exit 1
     fi
   '';
diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index f3d300ed31d2..a77fee8d3979 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -102,6 +102,7 @@
   variant ? "chromium", # Can be chromium, ungoogled, or helium
   ungoogled-chromium,
   helium,
+  helium-linux ? null,
   # Optional dependencies:
   libgcrypt ? null, # cupsSupport
   systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
@@ -192,9 +193,14 @@ let
     inherit helium;
   };
 
-  ungoogler = ungooglers.${variant} {
-    inherit (upstream-info.deps.ungoogled-patches) rev hash;
-  };
+  ungoogler = ungooglers.${variant} (
+    {
+      inherit (upstream-info.deps.ungoogled-patches) rev hash;
+    }
+    // lib.optionalAttrs (variant == "helium") {
+      inherit helium-linux;
+    }
+  );
 
   # There currently isn't a (much) more concise way to get a stdenv
   # that uses lld as its linker without bootstrapping pkgsLLVM; see
@@ -1092,8 +1098,16 @@ let
         ${ungoogler}/utils/domain_substitution.py apply -r ${ungoogler}/domain_regex.list -f ${ungoogler}/domain_substitution.list -c ./ungoogled-domsubcache.tar.gz .
       ''
       + lib.optionalString (variant == "helium") ''
+        # Apply helium-linux patches BEFORE name substitution,
+        # as the patch context expects "Chromium" not "Helium"
+        for p in ${ungoogler}/patches/helium/linux/*.patch; do
+          if [ -f "$p" ]; then
+            echo "Applying helium-linux patch: $(basename $p)"
+            patch -Np1 --fuzz=2 --no-backup-if-mismatch < "$p"
+          fi
+        done
         ${ungoogler}/utils/name_substitution.py --sub -t .
-        ${ungoogler}/utils/helium_version.py --tree ${ungoogler} --chromium-tree .
+        ${ungoogler}/utils/helium_version.py --tree ${ungoogler} --platform-tree ${helium-linux} --chromium-tree .
         ${ungoogler}/utils/replace_resources.py ${ungoogler}/resources/helium_resources.txt ${ungoogler}/resources .
       '';
 
diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index e160c51d00c7..72a378d985fc 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -56,6 +56,7 @@ let
         proprietaryCodecs
         cupsSupport
         variant
+        helium-linux
         ;
       gnChromium = buildPackages.gn.override upstream-info.deps.gn;
     };
@@ -71,12 +72,25 @@ let
     # patched into their shebangs.
     ungoogled-chromium = pkgsBuildBuild.callPackage ./variants/ungoogled { };
 
+    # Helium-linux provides Linux-specific patches applied during build.
+    helium-linux =
+      if variant == "helium" then
+        pkgs.fetchFromGitHub {
+          owner = "imputnet";
+          repo = "helium-linux";
+          inherit (upstream-info.deps.helium-linux) rev hash;
+        }
+      else
+        null;
+
     # so is helium.
     helium = pkgsBuildBuild.callPackage ./variants/helium { };
   };
 
   sandboxExecutableName = chromium.browser.passthru.sandboxExecutableName;
 
+  browserName = if variant == "helium" then "helium" else "chromium";
+
   # We want users to be able to enableWideVine without rebuilding all of
   # chromium, so we have a separate derivation here that copies chromium
   # and adds the unfree WidevineCdm.
@@ -88,8 +102,8 @@ let
       runCommand (browser.name + "-wv") { version = browser.version; } ''
         mkdir -p $out
         cp -a ${browser}/* $out/
-        chmod u+w $out/libexec/chromium
-        cp -a ${widevine-cdm}/share/google/chrome/WidevineCdm $out/libexec/chromium/
+        chmod u+w $out/libexec/${browserName}
+        cp -a ${widevine-cdm}/share/google/chrome/WidevineCdm $out/libexec/${browserName}/
       ''
     else
       browser;
@@ -125,7 +139,7 @@ stdenv.mkDerivation {
 
   buildCommand =
     let
-      browserBinary = "${chromiumWV}/libexec/chromium/chromium";
+      browserBinary = "${chromiumWV}/libexec/${browserName}/${browserName}";
       libPath = lib.makeLibraryPath [
         libva
         pipewire
@@ -134,16 +148,16 @@ stdenv.mkDerivation {
         gtk4
         libkrb5
       ];
-
+      defaultDataDir = if variant == "helium" then "net.imput.helium" else browserName;
     in
     ''
       mkdir -p "$out/bin"
 
-      makeWrapper "${browserBinary}" "$out/bin/chromium" \
+      makeWrapper "${browserBinary}" "$out/bin/${browserName}" \
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
         --add-flags ${lib.escapeShellArg commandLineArgs}
 
-      ed -v -s "$out/bin/chromium" << EOF
+      ed -v -s "$out/bin/${browserName}" << EOF
       2i
 
       if [ -x "/run/wrappers/bin/${sandboxExecutableName}" ]
@@ -154,7 +168,7 @@ stdenv.mkDerivation {
       fi
 
       # Make generated desktop shortcuts have a valid executable name.
-      export CHROME_WRAPPER='chromium'
+      export CHROME_WRAPPER='${browserName}'
 
     ''
     + lib.optionalString (libPath != "") ''
@@ -182,7 +196,7 @@ stdenv.mkDerivation {
 
       ln -sv "${chromium.browser.sandbox}" "$sandbox"
 
-      ln -s "$out/bin/chromium" "$out/bin/chromium-browser"
+      ln -s "$out/bin/${browserName}" "$out/bin/${browserName}-browser"
 
       mkdir -p "$out/share"
       for f in '${chromiumWV}'/share/*; do
diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
index 98bbcf667d51..8d98f3020750 100644
--- a/pkgs/applications/networking/browsers/chromium/info.json
+++ b/pkgs/applications/networking/browsers/chromium/info.json
@@ -1740,7 +1740,11 @@
         "rev": "0.20.3",
         "hash": "sha256-c5L5Hm65m2l2muC6jnnXBy3q6pMu9FnsIrEXtgtPBFo="
       },
-      "npmHash": "sha256-pF0JtwFpPC4/fodbhSJnQKkczA9WlDg4VqEAy9aDVLg="
+      "npmHash": "sha256-pF0JtwFpPC4/fodbhSJnQKkczA9WlDg4VqEAy9aDVLg=",
+      "helium-linux": {
+        "rev": "83027a19267e526f08e25a3af1a30b45ee7e3e2e",
+        "hash": "sha256-m4tmykXnv+bziDjbSlj1D9P+qnjy2617jxo+ZZEVBwk="
+      }
     },
     "DEPS": {
       "src": {
diff --git a/pkgs/applications/networking/browsers/chromium/variants/helium/default.nix b/pkgs/applications/networking/browsers/chromium/variants/helium/default.nix
index 6c067cce30cf..6e6ed247d711 100644
--- a/pkgs/applications/networking/browsers/chromium/variants/helium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/variants/helium/default.nix
@@ -3,18 +3,18 @@
   fetchFromGitHub,
   python3,
   makeWrapper,
-  fetchpatch,
   patch,
+  lib,
 }:
 
 {
   rev,
   hash,
+  helium-linux ? null,
 }:
 
 stdenv.mkDerivation {
   pname = "helium";
-
   version = rev;
 
   src = fetchFromGitHub {
@@ -23,6 +23,8 @@ stdenv.mkDerivation {
     inherit rev hash;
   };
 
+  inherit helium-linux;
+
   buildPhase = ''
     runHook preBuild
     python3 ./utils/generate_resources.py ./resources/generate_resources.txt ./resources
@@ -31,21 +33,21 @@ stdenv.mkDerivation {
   '';
 
   buildInputs = [
-    (python3.withPackages (
-      ps: with ps; [
-        pillow
-      ]
-    ))
+    (python3.withPackages (ps: with ps; [ pillow ]))
     patch
   ];
 
-  nativeBuildInputs = [
-    makeWrapper
-  ];
+  nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
     mkdir $out
     cp -R * $out/
+  ''
+  + lib.optionalString (helium-linux != null) ''
+    mkdir -p $out/patches/helium/linux
+    cp -r ${helium-linux}/patches/helium/linux/* $out/patches/helium/linux/
+  ''
+  + ''
     wrapProgram $out/utils/patches.py --add-flags "apply" --prefix PATH : "${patch}/bin"
   '';
 }
