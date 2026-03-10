From: "lveneris" <tyler@kludgecs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] chromium, ungoogled-chromium: introduce variant-aware packaging structure
Date: Tue, 10 Mar 2026 15:58:07 +0000
Message-ID: <498572.patch.0ed37e66f129@nixpkgs.nixlore.dev>
In-Reply-To: <498572@nixpkgs.nixlore.dev>
References: <498572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498572/commits/0ed37e66f12992a485255fded985298a3918b9ef
X-GitHub-Login: lveneris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: AsterisMono <noa@requiem.garden>
---
 .../networking/browsers/chromium/browser.nix  | 54 ++++++-------------
 .../networking/browsers/chromium/common.nix   | 23 ++++----
 .../networking/browsers/chromium/default.nix  | 13 +++--
 .../networking/browsers/chromium/info.json    |  2 +-
 .../browsers/chromium/ungoogled-flags.toml    | 18 -------
 .../browsers/chromium/ungoogled.nix           | 48 -----------------
 .../browsers/chromium/variants/meta.nix       | 36 +++++++++++++
 .../chromium/variants/ungoogled/default.nix   | 48 +++++++++++++++++
 .../chromium/variants/ungoogled/flags.toml    | 18 +++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 10 files changed, 137 insertions(+), 125 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/chromium/ungoogled-flags.toml
 delete mode 100644 pkgs/applications/networking/browsers/chromium/ungoogled.nix
 create mode 100644 pkgs/applications/networking/browsers/chromium/variants/meta.nix
 create mode 100644 pkgs/applications/networking/browsers/chromium/variants/ungoogled/default.nix
 create mode 100644 pkgs/applications/networking/browsers/chromium/variants/ungoogled/flags.toml

diff --git a/pkgs/applications/networking/browsers/chromium/browser.nix b/pkgs/applications/networking/browsers/chromium/browser.nix
index 269f858ef235..698fc825cd66 100644
--- a/pkgs/applications/networking/browsers/chromium/browser.nix
+++ b/pkgs/applications/networking/browsers/chromium/browser.nix
@@ -3,7 +3,7 @@
   mkChromiumDerivation,
   chromiumVersionAtLeast,
   enableWideVine,
-  ungoogled,
+  variant,
 }:
 
 mkChromiumDerivation (base: rec {
@@ -85,42 +85,18 @@ mkChromiumDerivation (base: rec {
 
   requiredSystemFeatures = [ "big-parallel" ];
 
-  meta = {
-    description =
-      "Open source web browser from Google"
-      + lib.optionalString ungoogled ", with dependencies on Google web services removed";
-    longDescription = ''
-      Chromium is an open source web browser from Google that aims to build a
-      safer, faster, and more stable way for all Internet users to experience
-      the web. It has a minimalist user interface and provides the vast majority
-      of source code for Google Chrome (which has some additional features).
-    '';
-    homepage =
-      if ungoogled then
-        "https://github.com/ungoogled-software/ungoogled-chromium"
-      else
-        "https://www.chromium.org/";
-    # Maintainer pings for this derivation are highly unreliable.
-    # If you add yourself as maintainer here, please also add yourself as CODEOWNER.
-    maintainers =
-      with lib.maintainers;
-      if ungoogled then
-        [
-          networkexception
-          emilylange
-        ]
-      else
-        [
-          networkexception
-          emilylange
-        ];
-    license = if enableWideVine then lib.licenses.unfree else lib.licenses.bsd3;
-    platforms = lib.platforms.linux;
-    mainProgram = "chromium";
-    hydraPlatforms = [
-      "aarch64-linux"
-      "x86_64-linux"
-    ];
-    timeout = 172800; # 48 hours (increased from the Hydra default of 10h)
-  };
+  meta =
+    let
+      upstreamMeta = (import ./variants/meta.nix lib).${variant}.meta;
+    in
+    upstreamMeta
+    // {
+      license = if enableWideVine then lib.licenses.unfree else lib.licenses.bsd3;
+      platforms = lib.platforms.linux;
+      hydraPlatforms = [
+        "aarch64-linux"
+        "x86_64-linux"
+      ];
+      timeout = 172800; # 48 hours (increased from the Hydra default of 10h)
+    };
 })
diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 235d2ec696f9..3c1b22c577ec 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -99,7 +99,7 @@
   cups ? null,
   proprietaryCodecs ? true,
   libpulseaudio ? null,
-  ungoogled ? false,
+  variant ? "chromium", # Can be chromium or ungoogled
   ungoogled-chromium,
   # Optional dependencies:
   libgcrypt ? null, # cupsSupport
@@ -110,6 +110,8 @@
 buildFun:
 
 let
+  isUngoogled = lib.elem variant ["ungoogled"];
+
   python3WithPackages = python3.pythonOnBuildForHost.withPackages (
     ps: with ps; [
       ply
@@ -419,7 +421,7 @@ let
   };
 
   base = rec {
-    pname = "${lib.optionalString ungoogled "ungoogled-"}${packageName}-unwrapped";
+    pname = ((import ./variants/meta.nix lib).${variant}).pname + "-unwrapped";
     inherit (upstream-info) version;
     inherit packageName buildType buildPath;
 
@@ -664,7 +666,7 @@ let
         hash = "sha256-xf1Jq5v3InXkiVH0uT7+h1HPwZse5MDcHKuJNjSLR6k=";
       })
     ]
-    ++ lib.optionals (!chromiumVersionAtLeast "154" && !ungoogled) [
+    ++ lib.optionals (!chromiumVersionAtLeast "154" && !isUngoogled) [
       # Same as the patch above, but from ungoogled-chromium and much
       # cleaner (and smaller) than reverting an endless chain of CLs.
       (fetchpatch {
@@ -674,7 +676,7 @@ let
         hash = "sha256-Ho5I33FOgtYHvKSZlWXWuBaqnSHqy4+f6EZdiL+/rRQ=";
       })
     ]
-    ++ lib.optionals (versionRange "154" "155" && !ungoogled) [
+    ++ lib.optionals (versionRange "154" "155" && !isUngoogled) [
       # Error: Cannot find module @rollup/rollup-linux-x64-gnu.
       # Essentially build-with-wasm-rollup.patch from the not yet merged PR for M154:
       # https://github.com/ungoogled-software/ungoogled-chromium/pull/3966
@@ -686,8 +688,7 @@ let
         hash = "sha256-o+jpDMfelVSTGcT9Ehl6zg92GOXg0cOP25MHYzOH4RQ=";
       })
     ]
-    ++ lib.optionals (!ungoogled) [
-      # Revert CL 7457194 to fix the following error:
+    ++ lib.optionals (!isUngoogled) [
       #  ERROR at //chrome/test/BUILD.gn:6355:9: Unable to load "/build/src/components/variations/test_data/cipd/BUILD.gn".
       #  "//components/variations/test_data/cipd:single_group_per_study_prefer_existing_behavior_seed",
       (fetchpatch {
@@ -827,7 +828,7 @@ let
       # both (all) architectures instead.
       ./patches/chromium-151-dawn-use-Go-from-PATH.patch
     ]
-    ++ lib.optionals (chromiumVersionAtLeast "151.0.7922.169" && !ungoogled) [
+    ++ lib.optionals (chromiumVersionAtLeast "151.0.7922.169" && !isUngoogled) [
       # Don't show misleading Terms of Service dialog on first run that literally says [^1]
       #
       # > This Space Intentionally Blank
@@ -1006,13 +1007,13 @@ let
 
         patchShebangs .
       ''
-      + lib.optionalString ungoogled ''
+      + lib.optionalString isUngoogled ''
         # Prune binaries (ungoogled only) *before* linking our own binaries:
         ${ungoogler}/utils/prune_binaries.py . ${ungoogler}/pruning.list || echo "some errors"
       ''
       + ''
         # Link to our own Node.js and Java (required during the build):
-        mkdir -p third_party/node/linux/node-linux-x64/bin${lib.optionalString ungoogled " third_party/jdk/current/bin/"}
+        mkdir -p third_party/node/linux/node-linux-x64/bin${lib.optionalString isUngoogled " third_party/jdk/current/bin/"}
         ln -sf "${pkgsBuildHost.nodejs}/bin/node" third_party/node/linux/node-linux-x64/bin/node
         ln -s "${pkgsBuildHost.jdk17_headless}/bin/java" third_party/jdk/current/bin/
 
@@ -1074,7 +1075,7 @@ let
             substituteInPlace build/toolchain/linux/BUILD.gn \
               --replace 'toolprefix = "aarch64-linux-gnu-"' 'toolprefix = ""'
           ''
-      + lib.optionalString ungoogled ''
+      + lib.optionalString isUngoogled ''
         ${ungoogler}/utils/patches.py . ${ungoogler}/patches
         ${ungoogler}/utils/domain_substitution.py apply -r ${ungoogler}/domain_regex.list -f ${ungoogler}/domain_substitution.list -c ./ungoogled-domsubcache.tar.gz .
       '';
@@ -1220,7 +1221,7 @@ let
         use_typescript_go = false;
         devtools_use_typescript_go = false;
       }
-      // lib.optionalAttrs ungoogled (lib.importTOML ./ungoogled-flags.toml)
+      // lib.optionalAttrs variant == "ungoogled" (lib.importTOML ./variants/ungoogled/flags.toml)
       // (extraAttrs.gnFlags or { })
     );
 
diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 25a2463a2ec0..ab5b5f803c08 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -25,11 +25,10 @@
 
   # package customization
   # Note: enable* flags should not require full rebuilds (i.e. only affect the wrapper)
-  upstream-info ?
-    (lib.importJSON ./info.json).${if !ungoogled then "chromium" else "ungoogled-chromium"},
+  upstream-info ? (lib.importJSON ./info.json).${variant},
   proprietaryCodecs ? true,
   enableWideVine ? false,
-  ungoogled ? false, # Whether to build chromium or ungoogled-chromium
+  variant ? "chromium", # Can be chromium or ungoogled
   cupsSupport ? true,
   commandLineArgs ? "",
   pkgsBuildBuild,
@@ -56,13 +55,13 @@ let
       inherit
         proprietaryCodecs
         cupsSupport
-        ungoogled
+        variant
         ;
       gnChromium = buildPackages.gn.override upstream-info.deps.gn;
     };
 
     browser = callPackage ./browser.nix {
-      inherit chromiumVersionAtLeast enableWideVine ungoogled;
+      inherit chromiumVersionAtLeast enableWideVine variant;
     };
 
     # ungoogled-chromium is, contrary to its name, not a build of
@@ -70,7 +69,7 @@ let
     # Therefore, it needs to come from buildPackages, because it
     # contains python scripts which get /nix/store/.../bin/python3
     # patched into their shebangs.
-    ungoogled-chromium = pkgsBuildBuild.callPackage ./ungoogled.nix { };
+    ungoogled-chromium = pkgsBuildBuild.callPackage ./variants/ungoogled { };
   };
 
   sandboxExecutableName = chromium.browser.passthru.sandboxExecutableName;
@@ -94,7 +93,7 @@ let
 
 in
 stdenv.mkDerivation {
-  pname = lib.optionalString ungoogled "ungoogled-" + "chromium";
+  inherit ((import ./variants/meta.nix lib).${variant}) pname;
   inherit (chromium.browser) version;
 
   nativeBuildInputs = [
diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
index 26d0d4b2a549..816313fa8401 100644
--- a/pkgs/applications/networking/browsers/chromium/info.json
+++ b/pkgs/applications/networking/browsers/chromium/info.json
@@ -862,7 +862,7 @@
       }
     }
   },
-  "ungoogled-chromium": {
+  "ungoogled": {
     "version": "156.0.8078.79",
     "deps": {
       "depot_tools": {
diff --git a/pkgs/applications/networking/browsers/chromium/ungoogled-flags.toml b/pkgs/applications/networking/browsers/chromium/ungoogled-flags.toml
deleted file mode 100644
index 8394b02408c3..000000000000
--- a/pkgs/applications/networking/browsers/chromium/ungoogled-flags.toml
+++ /dev/null
@@ -1,18 +0,0 @@
-chrome_pgo_phase=0
-clang_use_chrome_plugins=false
-disable_fieldtrial_testing_config=true
-enable_hangout_services_extension=false
-enable_mdns=false
-enable_remoting=false
-enable_reporting=false
-enable_service_discovery=false
-enable_widevine=true
-exclude_unwind_tables=true
-google_api_key=""
-google_default_client_id=""
-google_default_client_secret=""
-safe_browsing_mode=0
-treat_warnings_as_errors=false
-use_official_google_api_keys=false
-use_unofficial_version_number=false
-v8_drumbrake_bounds_checks=true
diff --git a/pkgs/applications/networking/browsers/chromium/ungoogled.nix b/pkgs/applications/networking/browsers/chromium/ungoogled.nix
deleted file mode 100644
index 9fcd9d9eabe7..000000000000
--- a/pkgs/applications/networking/browsers/chromium/ungoogled.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  python3Packages,
-  makeWrapper,
-  patch,
-}:
-
-{
-  rev,
-  hash,
-}:
-
-stdenv.mkDerivation {
-  pname = "ungoogled-chromium";
-
-  version = rev;
-
-  src = fetchFromGitHub {
-    owner = "ungoogled-software";
-    repo = "ungoogled-chromium";
-    inherit rev hash;
-  };
-
-  dontBuild = true;
-
-  buildInputs = [
-    python3Packages.python
-    patch
-  ];
-
-  nativeBuildInputs = [
-    makeWrapper
-  ];
-
-  patchPhase = ''
-    sed -i '/chromium-widevine/d' patches/series
-
-    substituteInPlace utils/prune_binaries.py \
-      --replace-fail "KEEP_SUFFIXES = (" "KEEP_SUFFIXES = ('.patch', "
-  '';
-
-  installPhase = ''
-    mkdir $out
-    cp -R * $out/
-    wrapProgram $out/utils/patches.py --add-flags "apply" --prefix PATH : "${patch}/bin"
-  '';
-}
diff --git a/pkgs/applications/networking/browsers/chromium/variants/meta.nix b/pkgs/applications/networking/browsers/chromium/variants/meta.nix
new file mode 100644
index 000000000000..4f1587a9223f
--- /dev/null
+++ b/pkgs/applications/networking/browsers/chromium/variants/meta.nix
@@ -0,0 +1,36 @@
+lib: rec {
+  chromium = {
+    pname = "chromium";
+    meta = {
+      description = "Open source web browser from Google";
+      longDescription = ''
+        Chromium is an open source web browser from Google that aims to build a
+        safer, faster, and more stable way for all Internet users to experience
+        the web. It has a minimalist user interface and provides the vast majority
+        of source code for Google Chrome (which has some additional features).
+      '';
+      homepage = "https://www.chromium.org";
+      license = lib.licenses.bsd3;
+      mainProgram = "chromium";
+      # Maintainer pings for this derivation are highly unreliable.
+      # If you add yourself as maintainer here, please also add yourself as CODEOWNER.
+      maintainers = with lib.maintainers; [
+        networkexception
+        emilylange
+      ];
+    };
+  };
+  ungoogled = {
+    pname = "ungoogled-chromium";
+    meta = {
+      description = chromium.meta.description + ", with dependencies on Google web services removed";
+      homepage = "https://github.com/ungoogled-software/ungoogled-chromium";
+      inherit (chromium.meta)
+        longDescription
+        license
+        mainProgram
+        maintainers
+        ;
+    };
+  };
+}
diff --git a/pkgs/applications/networking/browsers/chromium/variants/ungoogled/default.nix b/pkgs/applications/networking/browsers/chromium/variants/ungoogled/default.nix
new file mode 100644
index 000000000000..9fcd9d9eabe7
--- /dev/null
+++ b/pkgs/applications/networking/browsers/chromium/variants/ungoogled/default.nix
@@ -0,0 +1,48 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  python3Packages,
+  makeWrapper,
+  patch,
+}:
+
+{
+  rev,
+  hash,
+}:
+
+stdenv.mkDerivation {
+  pname = "ungoogled-chromium";
+
+  version = rev;
+
+  src = fetchFromGitHub {
+    owner = "ungoogled-software";
+    repo = "ungoogled-chromium";
+    inherit rev hash;
+  };
+
+  dontBuild = true;
+
+  buildInputs = [
+    python3Packages.python
+    patch
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  patchPhase = ''
+    sed -i '/chromium-widevine/d' patches/series
+
+    substituteInPlace utils/prune_binaries.py \
+      --replace-fail "KEEP_SUFFIXES = (" "KEEP_SUFFIXES = ('.patch', "
+  '';
+
+  installPhase = ''
+    mkdir $out
+    cp -R * $out/
+    wrapProgram $out/utils/patches.py --add-flags "apply" --prefix PATH : "${patch}/bin"
+  '';
+}
diff --git a/pkgs/applications/networking/browsers/chromium/variants/ungoogled/flags.toml b/pkgs/applications/networking/browsers/chromium/variants/ungoogled/flags.toml
new file mode 100644
index 000000000000..59f19c889b12
--- /dev/null
+++ b/pkgs/applications/networking/browsers/chromium/variants/ungoogled/flags.toml
@@ -0,0 +1,18 @@
+build_with_tflite_lib=false
+chrome_pgo_phase=0
+clang_use_chrome_plugins=false
+disable_fieldtrial_testing_config=true
+enable_hangout_services_extension=false
+enable_mdns=false
+enable_remoting=false
+enable_reporting=false
+enable_service_discovery=false
+enable_widevine=true
+exclude_unwind_tables=true
+google_api_key=""
+google_default_client_id=""
+google_default_client_secret=""
+safe_browsing_mode=0
+treat_warnings_as_errors=false
+use_official_google_api_keys=false
+use_unofficial_version_number=false
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 91340d1eaaca..99b5c29d36dc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8958,7 +8958,7 @@ with pkgs;
   ungoogled-chromium = callPackage ../applications/networking/browsers/chromium (
     (config.chromium or { })
     // {
-      ungoogled = true;
+      variant = "ungoogled";
     }
   );
 
