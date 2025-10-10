From: "Noa Virellia" <cmiki@amono.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] chromium, ungoogled-chromium: introduce variant-aware packaging structure
Date: Fri, 10 Oct 2025 05:34:06 +0000
Message-ID: <450560.patch.7c60c0f51ebe@nixpkgs.nixlore.dev>
In-Reply-To: <450560@nixpkgs.nixlore.dev>
References: <450560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450560/commits/7c60c0f51ebeed7890bbe23f5dd8d6e21f80685c
X-GitHub-Login: pelikanade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/chromium/browser.nix  | 55 ++++++-------------
 .../networking/browsers/chromium/common.nix   | 22 +++++---
 .../networking/browsers/chromium/default.nix  | 13 ++---
 .../networking/browsers/chromium/info.json    |  4 +-
 .../browsers/chromium/ungoogled-flags.toml    | 18 ------
 .../browsers/chromium/ungoogled.nix           | 45 ---------------
 .../browsers/chromium/variants/meta.nix       | 34 ++++++++++++
 .../chromium/variants/ungoogled/default.nix   | 45 +++++++++++++++
 .../variants/ungoogled/ungoogled-flags.toml   | 18 ++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 10 files changed, 137 insertions(+), 119 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/chromium/ungoogled-flags.toml
 delete mode 100644 pkgs/applications/networking/browsers/chromium/ungoogled.nix
 create mode 100644 pkgs/applications/networking/browsers/chromium/variants/meta.nix
 create mode 100644 pkgs/applications/networking/browsers/chromium/variants/ungoogled/default.nix
 create mode 100644 pkgs/applications/networking/browsers/chromium/variants/ungoogled/ungoogled-flags.toml

diff --git a/pkgs/applications/networking/browsers/chromium/browser.nix b/pkgs/applications/networking/browsers/chromium/browser.nix
index 99d0f4bd1a68..516eb730703a 100644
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
@@ -81,42 +81,19 @@ mkChromiumDerivation (base: rec {
 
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
+      license = if enableWideVine then lib.licenses.unfree else upstreamMeta.license;
+      platforms = lib.platforms.linux;
+      mainProgram = "chromium";
+      hydraPlatforms = [
+        "aarch64-linux"
+        "x86_64-linux"
+      ];
+      timeout = 172800; # 48 hours (increased from the Hydra default of 10h)
+    };
 })
diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index e9ffcd726d0e..8f3f265769f0 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -92,7 +92,7 @@
   proprietaryCodecs ? true,
   pulseSupport ? false,
   libpulseaudio ? null,
-  ungoogled ? false,
+  variant ? "chromium",
   ungoogled-chromium,
   # Optional dependencies:
   libgcrypt ? null, # cupsSupport
@@ -175,7 +175,11 @@ let
   buildPath = "out/${buildType}";
   libExecPath = "$out/libexec/${packageName}";
 
-  ungoogler = ungoogled-chromium {
+  ungooglers = {
+    ungoogled = ungoogled-chromium;
+  };
+
+  ungoogler = ungooglers.${variant} {
     inherit (upstream-info.deps.ungoogled-patches) rev hash;
   };
 
@@ -267,7 +271,7 @@ let
   );
 
   base = rec {
-    pname = "${lib.optionalString ungoogled "ungoogled-"}${packageName}-unwrapped";
+    inherit ((import ./variants/meta.nix lib).${variant}) pname;
     inherit (upstream-info) version;
     inherit packageName buildType buildPath;
 
@@ -645,13 +649,15 @@ let
 
         patchShebangs .
       ''
-      + lib.optionalString ungoogled ''
+      + lib.optionalString (variant == "ungoogled") ''
         # Prune binaries (ungoogled only) *before* linking our own binaries:
         ${ungoogler}/utils/prune_binaries.py . ${ungoogler}/pruning.list || echo "some errors"
       ''
       + ''
         # Link to our own Node.js and Java (required during the build):
-        mkdir -p third_party/node/linux/node-linux-x64/bin${lib.optionalString ungoogled " third_party/jdk/current/bin/"}
+        mkdir -p third_party/node/linux/node-linux-x64/bin${
+          lib.optionalString (variant == "ungoogled") " third_party/jdk/current/bin/"
+        }
         ln -sf "${pkgsBuildHost.nodejs}/bin/node" third_party/node/linux/node-linux-x64/bin/node
         ln -s "${pkgsBuildHost.jdk17_headless}/bin/java" third_party/jdk/current/bin/
 
@@ -665,7 +671,7 @@ let
             substituteInPlace build/toolchain/linux/BUILD.gn \
               --replace 'toolprefix = "aarch64-linux-gnu-"' 'toolprefix = ""'
           ''
-      + lib.optionalString ungoogled ''
+      + lib.optionalString (variant == "ungoogled") ''
         ${ungoogler}/utils/patches.py . ${ungoogler}/patches
         ${ungoogler}/utils/domain_substitution.py apply -r ${ungoogler}/domain_regex.list -f ${ungoogler}/domain_substitution.list -c ./ungoogled-domsubcache.tar.gz .
       '';
@@ -794,7 +800,9 @@ let
         use_pulseaudio = true;
         link_pulseaudio = true;
       }
-      // lib.optionalAttrs ungoogled (lib.importTOML ./ungoogled-flags.toml)
+      // lib.optionalAttrs (variant == "ungoogled") (
+        lib.importTOML ./variants/ungoogled/ungoogled-flags.toml
+      )
       // (extraAttrs.gnFlags or { })
     );
 
diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index c0aaf6369ae1..b3bec90a33bd 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -26,11 +26,10 @@
 
   # package customization
   # Note: enable* flags should not require full rebuilds (i.e. only affect the wrapper)
-  upstream-info ?
-    (lib.importJSON ./info.json).${if !ungoogled then "chromium" else "ungoogled-chromium"},
+  upstream-info ? (lib.importJSON ./info.json).${variant},
   proprietaryCodecs ? true,
   enableWideVine ? false,
-  ungoogled ? false, # Whether to build chromium or ungoogled-chromium
+  variant ? "chromium", # chromium, ungoogled
   cupsSupport ? true,
   pulseSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
   commandLineArgs ? "",
@@ -77,13 +76,13 @@ let
         proprietaryCodecs
         cupsSupport
         pulseSupport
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
@@ -91,7 +90,7 @@ let
     # Therefore, it needs to come from buildPackages, because it
     # contains python scripts which get /nix/store/.../bin/python3
     # patched into their shebangs.
-    ungoogled-chromium = pkgsBuildBuild.callPackage ./ungoogled.nix { };
+    ungoogled-chromium = pkgsBuildBuild.callPackage ./variants/ungoogled { };
   };
 
   sandboxExecutableName = chromium.browser.passthru.sandboxExecutableName;
@@ -115,7 +114,7 @@ let
 
 in
 stdenv.mkDerivation {
-  pname = lib.optionalString ungoogled "ungoogled-" + "chromium";
+  inherit ((import ./variants/meta.nix lib).${variant}) pname;
   inherit (chromium.browser) version;
 
   nativeBuildInputs = [
diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
index 058ff8f0bff8..d1794f1c40f7 100644
--- a/pkgs/applications/networking/browsers/chromium/info.json
+++ b/pkgs/applications/networking/browsers/chromium/info.json
@@ -807,7 +807,7 @@
       }
     }
   },
-  "ungoogled-chromium": {
+  "ungoogled": {
     "version": "141.0.7390.107",
     "deps": {
       "depot_tools": {
@@ -1614,4 +1614,4 @@
       }
     }
   }
-}
+}
\ No newline at end of file
diff --git a/pkgs/applications/networking/browsers/chromium/ungoogled-flags.toml b/pkgs/applications/networking/browsers/chromium/ungoogled-flags.toml
deleted file mode 100644
index 59f19c889b12..000000000000
--- a/pkgs/applications/networking/browsers/chromium/ungoogled-flags.toml
+++ /dev/null
@@ -1,18 +0,0 @@
-build_with_tflite_lib=false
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
diff --git a/pkgs/applications/networking/browsers/chromium/ungoogled.nix b/pkgs/applications/networking/browsers/chromium/ungoogled.nix
deleted file mode 100644
index d4895b848544..000000000000
--- a/pkgs/applications/networking/browsers/chromium/ungoogled.nix
+++ /dev/null
@@ -1,45 +0,0 @@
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
index 000000000000..35a7c5f32cf2
--- /dev/null
+++ b/pkgs/applications/networking/browsers/chromium/variants/meta.nix
@@ -0,0 +1,34 @@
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
+      homepage = "https://www.chromium.org/";
+      license = lib.licenses.bsd3;
+      mainProgram = "chromium";
+      maintainers = with lib.maintainers; [
+        networkexception
+        emilylange
+      ];
+    };
+  };
+  ungoogled = {
+    pname = "ungoogled-chromium";
+    meta = {
+      description = "Open source web browser from Google, with dependencies on Google web services removed";
+      homepage = "https://github.com/ungoogled-software/ungoogled-chromium";
+      inherit (chromium.meta)
+        longDescription
+        mainProgram
+        maintainers
+        license
+        ;
+    };
+  };
+}
diff --git a/pkgs/applications/networking/browsers/chromium/variants/ungoogled/default.nix b/pkgs/applications/networking/browsers/chromium/variants/ungoogled/default.nix
new file mode 100644
index 000000000000..d4895b848544
--- /dev/null
+++ b/pkgs/applications/networking/browsers/chromium/variants/ungoogled/default.nix
@@ -0,0 +1,45 @@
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
+  '';
+
+  installPhase = ''
+    mkdir $out
+    cp -R * $out/
+    wrapProgram $out/utils/patches.py --add-flags "apply" --prefix PATH : "${patch}/bin"
+  '';
+}
diff --git a/pkgs/applications/networking/browsers/chromium/variants/ungoogled/ungoogled-flags.toml b/pkgs/applications/networking/browsers/chromium/variants/ungoogled/ungoogled-flags.toml
new file mode 100644
index 000000000000..59f19c889b12
--- /dev/null
+++ b/pkgs/applications/networking/browsers/chromium/variants/ungoogled/ungoogled-flags.toml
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
index 486b519307ce..eb3122e6fc27 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12731,7 +12731,7 @@ with pkgs;
   ungoogled-chromium = callPackage ../applications/networking/browsers/chromium (
     (config.chromium or { })
     // {
-      ungoogled = true;
+      variant = "ungoogled";
     }
   );
 
