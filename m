From: "zzbaron" <zzbarona@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] godot: add godotModules input for custom C++ godot module builds, add buildGodotModule
Date: Fri, 06 Mar 2026 00:34:03 +0000
Message-ID: <497034.patch.3687784c2a68@nixpkgs.nixlore.dev>
In-Reply-To: <497034@nixpkgs.nixlore.dev>
References: <497034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497034/commits/3687784c2a688bd5a84c75b869ae4d5278881bb8
X-GitHub-Login: ZZBaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/godot/build-godot-module.nix        |  47 +++++++
 pkgs/development/tools/godot/common.nix       | 129 ++++++++++--------
 pkgs/development/tools/godot/default.nix      |   2 +
 pkgs/top-level/all-packages.nix               |   1 +
 4 files changed, 125 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/development/tools/godot/build-godot-module.nix

diff --git a/pkgs/development/tools/godot/build-godot-module.nix b/pkgs/development/tools/godot/build-godot-module.nix
new file mode 100644
index 000000000000..be92a49e7a06
--- /dev/null
+++ b/pkgs/development/tools/godot/build-godot-module.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+}:
+
+{
+  name,
+  src,
+  version ? "unstable",
+  meta ? { },
+  passthru ? { },
+  ...
+}@args:
+
+stdenv.mkDerivation (
+  builtins.removeAttrs args [
+    "name"
+    "version"
+    "meta"
+    "passthru"
+  ]
+  // {
+    pname = "godot-module-${name}";
+    inherit version src;
+
+    dontBuild = true;
+    dontConfigure = true;
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p "$out/share/godot/modules/${name}"
+      cp -r . "$out/share/godot/modules/${name}/"
+      runHook postInstall
+    '';
+
+    meta = {
+      description = "Godot C++ module: ${name}";
+      license = lib.licenses.mit;
+    }
+    // meta;
+
+    passthru = {
+      moduleName = name;
+    }
+    // passthru;
+  }
+)
diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index 1ff39286d4bf..5e5bd30c0870 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -82,6 +82,13 @@
   wslay,
   zip,
   zstd,
+  # List of derivations produced by buildGodotModule.
+  # Each must install its source tree to $out/share/godot/modules/<name>/.
+  # Modules are copied to a writable directory before compilation because
+  # some modules write generated files into their own source tree during the
+  # SCons build, and Nix store paths are read-only.
+  godotModules ? [ ],
+  extraSconsFlags ? [ ],
 }:
 assert lib.asserts.assertOneOf "withPrecision" withPrecision [
   "single"
@@ -419,63 +426,76 @@ let
           # darwin needs $HOME/.cache/clang/ModuleCache.
           + lib.optionalString stdenv.hostPlatform.isDarwin ''
             export HOME=$(mktemp -d)
+          ''
+          + lib.optionalString (godotModules != [ ]) ''
+            echo "Copying custom Godot modules to writable build directory..."
+            mkdir -p "$NIX_BUILD_TOP/godot-modules"
+            ${lib.concatMapStringsSep "\n" (m: ''
+              cp -r --no-preserve=mode \
+                ${m}/share/godot/modules/. \
+                "$NIX_BUILD_TOP/godot-modules/"
+            '') godotModules}
+            chmod -R u+w "$NIX_BUILD_TOP/godot-modules"
           '';
 
         # From: https://github.com/godotengine/godot/blob/4.2.2-stable/SConstruct
-        sconsFlags = mkSconsFlagsFromAttrSet (
-          {
-            # Options from 'SConstruct'
-            precision = withPrecision; # Floating-point precision level
-            production = true; # Set defaults to build Godot for use in production
-            platform = withPlatform;
-            inherit target;
-            debug_symbols = true;
-
-            # Options from 'platform/linuxbsd/detect.py'
-            alsa = withAlsa;
-            dbus = withDbus; # Use D-Bus to handle screensaver and portal desktop settings
-            fontconfig = withFontconfig; # Use fontconfig for system fonts support
-            pulseaudio = withPulseaudio; # Use PulseAudio
-            speechd = withSpeechd; # Use Speech Dispatcher for Text-to-Speech support
-            touch = withTouch; # Enable touch events
-            udev = withUdev; # Use udev for gamepad connection callbacks
-            wayland = withWayland; # Compile with Wayland support
-            x11 = withX11; # Compile with X11 support
-
-            module_mono_enabled = withMono;
-
-            # aliasing bugs exist with hardening+LTO
-            # https://github.com/godotengine/godot/pull/104501
-            ccflags = "-fno-strict-aliasing";
-            # on darwin: ld: unknown option: --build-id
-            linkflags = lib.optionalString (!stdenv.hostPlatform.isDarwin) "-Wl,--build-id";
-
-            # libraries that aren't available in nixpkgs
-            builtin_msdfgen = true;
-            builtin_rvo2_2d = true;
-            builtin_rvo2_3d = true;
-            builtin_xatlas = true;
-
-            # using system clipper2 is currently not implemented
-            builtin_clipper2 = true;
-
-            use_sowrap = false;
-          }
-          // lib.optionalAttrs (lib.versionOlder version "4.4") {
-            # libraries that aren't available in nixpkgs
-            builtin_squish = true;
+        sconsFlags =
+          mkSconsFlagsFromAttrSet (
+            {
+              # Options from 'SConstruct'
+              precision = withPrecision; # Floating-point precision level
+              production = true; # Set defaults to build Godot for use in production
+              platform = withPlatform;
+              inherit target;
+              debug_symbols = true;
+
+              # Options from 'platform/linuxbsd/detect.py'
+              alsa = withAlsa;
+              dbus = withDbus; # Use D-Bus to handle screensaver and portal desktop settings
+              fontconfig = withFontconfig; # Use fontconfig for system fonts support
+              pulseaudio = withPulseaudio; # Use PulseAudio
+              speechd = withSpeechd; # Use Speech Dispatcher for Text-to-Speech support
+              touch = withTouch; # Enable touch events
+              udev = withUdev; # Use udev for gamepad connection callbacks
+              wayland = withWayland; # Compile with Wayland support
+              x11 = withX11; # Compile with X11 support
+
+              module_mono_enabled = withMono;
+
+              # aliasing bugs exist with hardening+LTO
+              # https://github.com/godotengine/godot/pull/104501
+              ccflags = "-fno-strict-aliasing";
+              # on darwin: ld: unknown option: --build-id
+              linkflags = lib.optionalString (!stdenv.hostPlatform.isDarwin) "-Wl,--build-id";
+
+              # libraries that aren't available in nixpkgs
+              builtin_msdfgen = true;
+              builtin_rvo2_2d = true;
+              builtin_rvo2_3d = true;
+              builtin_xatlas = true;
+
+              # using system clipper2 is currently not implemented
+              builtin_clipper2 = true;
+
+              use_sowrap = false;
+            }
+            // lib.optionalAttrs (lib.versionOlder version "4.4") {
+              # libraries that aren't available in nixpkgs
+              builtin_squish = true;
 
-            # broken with system packages
-            builtin_miniupnpc = true;
-          }
-          // lib.optionalAttrs (lib.versionAtLeast version "4.5") {
-            redirect_build_objects = false; # Avoid copying build objects to output
-          }
-          # see postBuild
-          // lib.optionalAttrs (stdenv.hostPlatform.isDarwin && !(editor && withMono)) {
-            generate_bundle = "yes";
-          }
-        );
+              # broken with system packages
+              builtin_miniupnpc = true;
+            }
+            // lib.optionalAttrs (lib.versionAtLeast version "4.5") {
+              redirect_build_objects = false; # Avoid copying build objects to output
+            }
+            # see postBuild
+            // lib.optionalAttrs (stdenv.hostPlatform.isDarwin && !(editor && withMono)) {
+              generate_bundle = "yes";
+            }
+          )
+          ++ lib.optional (godotModules != [ ]) "custom_modules=$NIX_BUILD_TOP/godot-modules"
+          ++ extraSconsFlags;
 
         enableParallelBuilding = true;
 
@@ -626,7 +646,8 @@ let
           ++ lib.optionals stdenv.hostPlatform.isDarwin [
             apple-sdk_26
             moltenvk
-          ];
+          ]
+          ++ godotModules;
 
         nativeBuildInputs = [
           gettext
diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
index 9dd49e8a1cc7..ac92600d04b2 100644
--- a/pkgs/development/tools/godot/default.nix
+++ b/pkgs/development/tools/godot/default.nix
@@ -46,6 +46,8 @@ let
     };
 in
 rec {
+  buildGodotModule = callPackage ./build-godot-module.nix { };
+
   godot3 = callPackage ./3 { };
   godot3-export-templates = callPackage ./3/export-templates.nix { };
   godot3-headless = callPackage ./3/headless.nix { };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 07a3a5087eec..846379f73c32 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2116,6 +2116,7 @@ with pkgs;
   gnused = callPackage ../tools/text/gnused { };
 
   inherit (callPackage ../development/tools/godot { })
+    buildGodotModule
     godot3
     godot3-export-templates
     godot3-headless
