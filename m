From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-studio: add aarch64-darwin support
Date: Sun, 19 Jul 2026 01:34:53 +0000
Message-ID: <543384.patch.b8728694d575@nixpkgs.nixlore.dev>
In-Reply-To: <543384@nixpkgs.nixlore.dev>
References: <543384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543384/commits/b8728694d5752451b255369d843a314e1c8621a7
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 .../editors/android-studio/common.nix         | 365 ------------------
 .../editors/android-studio/darwin.nix         | 152 ++++++++
 .../editors/android-studio/default.nix        | 107 ++++-
 .../editors/android-studio/linux.nix          | 321 +++++++++++++++
 .../editors/android-studio/update.sh          |  58 ++-
 5 files changed, 610 insertions(+), 393 deletions(-)
 delete mode 100644 pkgs/applications/editors/android-studio/common.nix
 create mode 100644 pkgs/applications/editors/android-studio/darwin.nix
 create mode 100644 pkgs/applications/editors/android-studio/linux.nix

diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
deleted file mode 100644
index 3642e68731d2..000000000000
--- a/pkgs/applications/editors/android-studio/common.nix
+++ /dev/null
@@ -1,365 +0,0 @@
-{
-  channel,
-  pname,
-  version,
-  url,
-  sha256Hash,
-}:
-
-{
-  alsa-lib,
-  runtimeShell,
-  buildFHSEnv,
-  cacert,
-  coreutils,
-  dbus,
-  e2fsprogs,
-  expat,
-  fetchurl,
-  findutils,
-  file,
-  fontsConf,
-  git,
-  gnugrep,
-  gnused,
-  gnutar,
-  gtk3,
-  glib,
-  gzip,
-  fontconfig,
-  freetype,
-  libbsd,
-  libpulseaudio,
-  libGL,
-  libdrm,
-  libpng,
-  libuuid,
-  libsecret,
-  libx11,
-  libxcb,
-  libxkbcommon,
-  mesa-demos,
-  libxcb-wm,
-  libxcb-render-util,
-  libxcb-keysyms,
-  libxcb-image,
-  libxcb-cursor,
-  libxkbfile,
-  libxcomposite,
-  libxcursor,
-  libxdamage,
-  libxext,
-  libxfixes,
-  libxi,
-  libxrandr,
-  libxrender,
-  libxtst,
-  makeWrapper,
-  ncurses5,
-  nspr,
-  nss_latest,
-  pciutils,
-  pkgsi686Linux,
-  ps,
-  setxkbmap,
-  lib,
-  stdenv,
-  systemd,
-  unzip,
-  usbutils,
-  which,
-  runCommand,
-  wayland,
-  xkeyboard_config,
-  libsm,
-  libice,
-  zlib,
-  makeDesktopItem,
-  tiling_wm, # if we are using a tiling wm, need to set _JAVA_AWT_WM_NONREPARENTING in wrapper
-  androidenv,
-
-  forceWayland ? false,
-}:
-
-let
-  filename = "android-studio-${version}-linux.tar.gz";
-
-  androidStudio = stdenv.mkDerivation {
-    pname = "${pname}-unwrapped";
-    inherit version;
-
-    src = fetchurl {
-      url = url;
-      sha256 = sha256Hash;
-    };
-
-    nativeBuildInputs = [
-      unzip
-      makeWrapper
-    ];
-
-    # Causes the shebangs in interpreter scripts deployed to mobile devices to be patched, which Android does not understand
-    dontPatchShebangs = true;
-
-    installPhase = ''
-      cp -r . $out
-      wrapProgram $out/bin/studio \
-        --set-default JAVA_HOME "$out/jbr" \
-        --set ANDROID_EMULATOR_USE_SYSTEM_LIBS 1 \
-        --set QT_XKB_CONFIG_ROOT "${xkeyboard_config}/share/X11/xkb" \
-        ${lib.optionalString tiling_wm "--set _JAVA_AWT_WM_NONREPARENTING 1"} \
-        --set FONTCONFIG_FILE ${fontsConf} \
-        --prefix PATH : "${
-          lib.makeBinPath [
-
-            # Checked in studio.sh
-            coreutils
-            findutils
-            gnugrep
-            which
-            gnused
-
-            # For Android emulator
-            file
-            mesa-demos
-            pciutils
-            setxkbmap
-
-            # Used during setup wizard
-            gnutar
-            gzip
-
-            # Runtime stuff
-            git
-            ps
-            usbutils
-            libsecret
-          ]
-        }" \
-        --prefix LD_LIBRARY_PATH : "${
-          lib.makeLibraryPath [
-
-            # Crash at startup without these
-            fontconfig
-            freetype
-            libxext
-            libxi
-            libxrender
-            libxtst
-            libsecret
-
-            # No crash, but attempted to load at startup
-            e2fsprogs
-
-            # Gradle wants libstdc++.so.6
-            (lib.getLib stdenv.cc.cc)
-            # mksdcard wants 32 bit libstdc++.so.6
-            pkgsi686Linux.stdenv.cc.cc.lib
-
-            # aapt wants libz.so.1
-            zlib
-            pkgsi686Linux.zlib
-            # Support multiple monitors
-            libxrandr
-
-            # For Android emulator
-            alsa-lib
-            dbus
-            expat
-            libbsd
-            libpulseaudio
-            libuuid
-            libx11
-            libxcb
-            libxkbcommon
-            libxcb-wm
-            libxcb-render-util
-            libxcb-keysyms
-            libxcb-image
-            libxcb-cursor
-            libice
-            libsm
-            libxkbfile
-            libxcomposite
-            libxcursor
-            libxdamage
-            libxfixes
-            libGL
-            libdrm
-            libpng
-            nspr
-            nss_latest
-            systemd
-
-            # For GTKLookAndFeel
-            gtk3
-            glib
-
-            # For wayland support
-            wayland
-          ]
-        }" \
-        ${lib.optionalString forceWayland "--add-flags -Dawt.toolkit.name=WLToolkit"}
-
-      # AS launches LLDBFrontend with a custom LD_LIBRARY_PATH
-      wrapProgram $(find $out -name LLDBFrontend) --prefix LD_LIBRARY_PATH : "${
-        lib.makeLibraryPath [
-          ncurses5
-          zlib
-        ]
-      }"
-    '';
-    meta.mainProgram = "studio";
-  };
-
-  desktopItem = makeDesktopItem {
-    name = pname;
-    exec = pname;
-    icon = pname;
-    desktopName = "Android Studio (${channel} channel)";
-    comment = "The official Android IDE";
-    categories = [
-      "Development"
-      "IDE"
-    ];
-    startupNotify = true;
-    startupWMClass = "jetbrains-studio";
-  };
-
-  # Android Studio downloads prebuilt binaries as part of the SDK. These tools
-  # (e.g. `mksdcard`) have `/lib/ld-linux.so.2` set as the interpreter. An FHS
-  # environment is used as a work around for that.
-  fhsEnv = buildFHSEnv {
-    pname = "${pname}-fhs-env";
-    inherit version;
-    multiPkgs = pkgs: [
-      ncurses5
-
-      # Flutter can only search for certs Fedora-way.
-      (runCommand "fedoracert" { } ''
-        mkdir -p $out/etc/pki/tls/
-        ln -s ${cacert}/etc/ssl/certs $out/etc/pki/tls/certs
-      '')
-    ];
-  };
-  mkAndroidStudioWrapper =
-    {
-      androidStudio,
-      androidSdk ? null,
-    }:
-    runCommand "${pname}-${version}"
-      {
-        inherit pname version;
-        startScript =
-          let
-            hasAndroidSdk = androidSdk != null;
-            androidHome = lib.optionalString hasAndroidSdk "${androidSdk}/libexec/android-sdk";
-          in
-          ''
-            #!${runtimeShell}
-            ${lib.optionalString hasAndroidSdk ''
-              echo "=== nixpkgs Android Studio wrapper" >&2
-
-              # Default ANDROID_HOME to the packaged one, if not provided.
-              ANDROID_HOME="''${ANDROID_HOME-${androidHome}}"
-
-              if [ -d "$ANDROID_HOME" ]; then
-                export ANDROID_HOME
-                echo "  - ANDROID_HOME=$ANDROID_HOME" >&2
-
-                # Legacy compatibility.
-                export ANDROID_SDK_ROOT="$ANDROID_HOME"
-
-                # See if we can export ANDROID_NDK_ROOT too.
-                ANDROID_NDK_ROOT="$ANDROID_SDK_ROOT/ndk-bundle"
-                if [ ! -d "$ANDROID_NDK_ROOT" ]; then
-                  ANDROID_NDK_ROOT="$(ls "$ANDROID_SDK_ROOT/ndk/"* 2>/dev/null | head -n1)"
-                fi
-
-                if [ -d "$ANDROID_NDK_ROOT" ]; then
-                  export ANDROID_NDK_ROOT
-                  echo "  - ANDROID_NDK_ROOT=$ANDROID_NDK_ROOT" >&2
-                else
-                  unset ANDROID_NDK_ROOT
-                fi
-              else
-                unset ANDROID_HOME
-                unset ANDROID_SDK_ROOT
-              fi
-            ''}
-            exec ${lib.getExe fhsEnv} ${lib.getExe androidStudio} "$@"
-          '';
-        preferLocalBuild = true;
-        allowSubstitutes = false;
-        passthru =
-          let
-            withSdk = androidSdk: mkAndroidStudioWrapper { inherit androidStudio androidSdk; };
-          in
-          {
-            unwrapped = androidStudio;
-            full = withSdk androidenv.androidPkgs.androidsdk;
-            inherit withSdk;
-            sdk = androidSdk;
-            updateScript = [
-              ./update.sh
-              "${channel}"
-            ];
-          };
-        meta = {
-          description = "Official IDE for Android (${channel} channel)";
-          longDescription = ''
-            Android Studio is the official IDE for Android app development, based on
-            IntelliJ IDEA.
-          '';
-          homepage =
-            if channel == "stable" then
-              "https://developer.android.com/studio/index.html"
-            else
-              "https://developer.android.com/studio/preview/index.html";
-          license = with lib.licenses; [
-            asl20
-            unfree
-          ]; # The code is under Apache-2.0, but:
-          # If one selects Help -> Licenses in Android Studio, the dialog shows the following:
-          # "Android Studio includes proprietary code subject to separate license,
-          # including JetBrains CLion(R) (www.jetbrains.com/clion) and IntelliJ(R)
-          # IDEA Community Edition (www.jetbrains.com/idea)."
-          # Also: For actual development the Android SDK is required and the Google
-          # binaries are also distributed as proprietary software (unlike the
-          # source-code itself).
-          platforms = [ "x86_64-linux" ];
-          maintainers =
-            rec {
-              stable = with lib.maintainers; [
-                alapshin
-              ];
-              beta = stable;
-              canary = stable;
-              dev = stable;
-            }
-            ."${channel}";
-          teams =
-            rec {
-              stable = with lib.teams; [
-                android
-              ];
-              beta = stable;
-              canary = stable;
-              dev = stable;
-            }
-            ."${channel}";
-          mainProgram = pname;
-          sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-        };
-      }
-      ''
-        mkdir -p $out/{bin,share/pixmaps}
-
-        echo -n "$startScript" > $out/bin/${pname}
-        chmod +x $out/bin/${pname}
-
-        ln -s ${androidStudio}/bin/studio.png $out/share/pixmaps/${pname}.png
-        ln -s ${desktopItem}/share/applications $out/share/applications
-      '';
-in
-mkAndroidStudioWrapper { inherit androidStudio; }
diff --git a/pkgs/applications/editors/android-studio/darwin.nix b/pkgs/applications/editors/android-studio/darwin.nix
new file mode 100644
index 000000000000..11e03e6c640d
--- /dev/null
+++ b/pkgs/applications/editors/android-studio/darwin.nix
@@ -0,0 +1,152 @@
+{
+  channel,
+  pname,
+  version,
+  sources,
+  meta,
+}:
+
+{
+  androidenv,
+  fetchurl,
+  lib,
+  makeWrapper,
+  runCommand,
+  runtimeShell,
+  stdenvNoCC,
+  undmg,
+}:
+
+let
+  source = sources.${stdenvNoCC.hostPlatform.system};
+  appName =
+    {
+      stable = "Android Studio.app";
+      beta = "Android Studio Preview Beta.app";
+      canary = "Android Studio Preview Canary.app";
+      dev = "Android Studio Preview Dev.app";
+    }
+    .${channel};
+
+  androidStudio = stdenvNoCC.mkDerivation {
+    pname = "${pname}-unwrapped";
+    inherit version;
+
+    src = fetchurl {
+      inherit (source) url;
+      sha256 = source.sha256Hash;
+    };
+
+    nativeBuildInputs = [
+      makeWrapper
+      undmg
+    ];
+
+    sourceRoot = ".";
+    dontFixup = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      shopt -s nullglob
+      apps=( *.app )
+      if (( ''${#apps[@]} != 1 )); then
+        echo "expected exactly one app bundle, found ''${#apps[@]}" >&2
+        exit 1
+      fi
+
+      mkdir -p "$out/Applications/${appName}" "$out/bin"
+      cp -R "''${apps[0]}/." "$out/Applications/${appName}"
+      /usr/bin/xattr -cr "$out/Applications/${appName}"
+      makeWrapper \
+        "$out/Applications/${appName}/Contents/MacOS/studio" \
+        "$out/bin/studio"
+
+      runHook postInstall
+    '';
+
+    meta.mainProgram = "studio";
+  };
+
+  mkAndroidStudioWrapper =
+    {
+      androidStudio,
+      androidSdk ? null,
+    }:
+    runCommand "${pname}-${version}"
+      {
+        inherit pname version;
+        dontFixup = true;
+        startScript =
+          let
+            hasAndroidSdk = androidSdk != null;
+            androidHome = lib.optionalString hasAndroidSdk "${androidSdk}/libexec/android-sdk";
+          in
+          ''
+            #!${runtimeShell}
+            ${lib.optionalString hasAndroidSdk ''
+              echo "=== nixpkgs Android Studio wrapper" >&2
+
+              # Default ANDROID_HOME to the packaged one, if not provided.
+              ANDROID_HOME="''${ANDROID_HOME-${androidHome}}"
+
+              if [ -d "$ANDROID_HOME" ]; then
+                export ANDROID_HOME
+                echo "  - ANDROID_HOME=$ANDROID_HOME" >&2
+
+                # Legacy compatibility.
+                export ANDROID_SDK_ROOT="$ANDROID_HOME"
+
+                # See if we can export ANDROID_NDK_ROOT too.
+                ANDROID_NDK_ROOT="$ANDROID_SDK_ROOT/ndk-bundle"
+                if [ ! -d "$ANDROID_NDK_ROOT" ]; then
+                  ANDROID_NDK_ROOT="$(ls "$ANDROID_SDK_ROOT/ndk/"* 2>/dev/null | head -n1)"
+                fi
+
+                if [ -d "$ANDROID_NDK_ROOT" ]; then
+                  export ANDROID_NDK_ROOT
+                  echo "  - ANDROID_NDK_ROOT=$ANDROID_NDK_ROOT" >&2
+                else
+                  unset ANDROID_NDK_ROOT
+                fi
+              else
+                unset ANDROID_HOME
+                unset ANDROID_SDK_ROOT
+              fi
+            ''}
+            exec "${androidStudio}/Applications/${appName}/Contents/MacOS/studio" "$@"
+          '';
+        preferLocalBuild = true;
+        allowSubstitutes = false;
+        passthru =
+          let
+            withSdk = androidSdk: mkAndroidStudioWrapper { inherit androidStudio androidSdk; };
+          in
+          {
+            unwrapped = androidStudio;
+            full = withSdk androidenv.androidPkgs.androidsdk;
+            inherit withSdk;
+            sdk = androidSdk;
+            updateScript = [
+              ./update.sh
+              "${channel}"
+            ];
+          };
+        inherit meta;
+      }
+      ''
+        appDir="$out/Applications/${appName}/Contents"
+        unwrappedAppDir="${androidStudio}/Applications/${appName}/Contents"
+
+        mkdir -p "$appDir/MacOS" "$appDir/Resources" "$out/bin"
+        cp "$unwrappedAppDir/Info.plist" "$appDir/Info.plist"
+        cp "$unwrappedAppDir/Resources/"*.icns "$appDir/Resources/"
+
+        echo -n "$startScript" > "$appDir/MacOS/studio"
+        chmod +x "$appDir/MacOS/studio"
+        ln -s "../Applications/${appName}/Contents/MacOS/studio" "$out/bin/${pname}"
+
+        /usr/bin/codesign --force --sign - "$out/Applications/${appName}"
+      '';
+in
+mkAndroidStudioWrapper { inherit androidStudio; }
diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index b0db814d0bd8..978619337097 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -1,34 +1,117 @@
 {
   callPackage,
+  lib,
   makeFontsConf,
   buildFHSEnv,
+  stdenv,
   tiling_wm ? false,
 }:
 
 let
   mkStudio =
     opts:
-    callPackage (import ./common.nix opts) {
-      fontsConf = makeFontsConf {
-        fontDirectories = [ ];
+    let
+      inherit (opts) channel pname;
+      meta = {
+        description = "Official IDE for Android (${channel} channel)";
+        longDescription = ''
+          Android Studio is the official IDE for Android app development, based on
+          IntelliJ IDEA.
+        '';
+        homepage =
+          if channel == "stable" then
+            "https://developer.android.com/studio/index.html"
+          else
+            "https://developer.android.com/studio/preview/index.html";
+        license = with lib.licenses; [
+          asl20
+          unfree
+        ]; # The code is under Apache-2.0, but:
+        # If one selects Help -> Licenses in Android Studio, the dialog shows the following:
+        # "Android Studio includes proprietary code subject to separate license,
+        # including JetBrains CLion(R) (www.jetbrains.com/clion) and IntelliJ(R)
+        # IDEA Community Edition (www.jetbrains.com/idea)."
+        # Also: For actual development the Android SDK is required and the Google
+        # binaries are also distributed as proprietary software (unlike the
+        # source-code itself).
+        platforms = [
+          "x86_64-linux"
+          "aarch64-darwin"
+        ];
+        maintainers =
+          rec {
+            stable = with lib.maintainers; [
+              alapshin
+            ];
+            beta = stable;
+            canary = stable;
+            dev = stable;
+          }
+          ."${channel}";
+        teams =
+          rec {
+            stable = with lib.teams; [
+              android
+            ];
+            beta = stable;
+            canary = stable;
+            dev = stable;
+          }
+          ."${channel}";
+        mainProgram = pname;
+        sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
       };
-      inherit buildFHSEnv;
-      inherit tiling_wm;
-    };
+      builder = if stdenv.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix;
+    in
+    callPackage (import builder (opts // { inherit meta; })) (
+      if stdenv.hostPlatform.isDarwin then
+        { }
+      else
+        {
+          inherit buildFHSEnv tiling_wm;
+          fontsConf = makeFontsConf {
+            fontDirectories = [ ];
+          };
+        }
+    );
   stableVersion = {
     version = "2026.1.3.8"; # "Android Studio Quail 3 | 2026.1.3 Patch 1"
-    sha256Hash = "sha256-W9XuXW50exP4L7oyQTgL01jML0qEeBXI6GB1ffE9w18=";
-    url = "https://edgedl.me.gvt1.com/android/studio/ide-zips/2026.1.3.8/android-studio-quail3-patch1-linux.tar.gz";
+    sources = {
+      x86_64-linux = {
+        sha256Hash = "sha256-W9XuXW50exP4L7oyQTgL01jML0qEeBXI6GB1ffE9w18=";
+        url = "https://edgedl.me.gvt1.com/android/studio/ide-zips/2026.1.3.8/android-studio-quail3-patch1-linux.tar.gz";
+      };
+      aarch64-darwin = {
+        sha256Hash = "sha256-qnfvaRmyK+UVZtzXlgPDI/fEA/qR3HncQT7tf2oFwEg=";
+        url = "https://edgedl.me.gvt1.com/android/studio/install/2026.1.3.8/android-studio-quail3-patch1-mac_arm.dmg";
+      };
+    };
   };
   betaVersion = {
     version = "2026.1.3.6"; # "Android Studio Quail 3 | 2026.1.3 RC 2"
-    sha256Hash = "sha256-Mgwy+Cbx5yBCHWUEcvMfAsC1zMk3j7A5fWtMrVJgmAk=";
-    url = "https://edgedl.me.gvt1.com/android/studio/ide-zips/2026.1.3.6/android-studio-quail3-rc2-linux.tar.gz";
+    sources = {
+      x86_64-linux = {
+        sha256Hash = "sha256-Mgwy+Cbx5yBCHWUEcvMfAsC1zMk3j7A5fWtMrVJgmAk=";
+        url = "https://edgedl.me.gvt1.com/android/studio/ide-zips/2026.1.3.6/android-studio-quail3-rc2-linux.tar.gz";
+      };
+      aarch64-darwin = {
+        sha256Hash = "sha256-5SJmTQRweFeAJsZWv0vHgK+ZtSHu0gp+al8iDGEAg+E=";
+        url = "https://edgedl.me.gvt1.com/android/studio/install/2026.1.3.6/android-studio-quail3-rc2-mac_arm.dmg";
+      };
+    };
   };
   latestVersion = {
     version = "2026.1.4.4"; # "Android Studio Quail 4 | 2026.1.4 Canary 4"
-    sha256Hash = "sha256-gcVlZzJ1/euSsKVrmYLXHt1Ym2kNghTzIk6crZXhGKQ=";
-    url = "https://edgedl.me.gvt1.com/android/studio/ide-zips/2026.1.4.4/android-studio-quail4-canary4-linux.tar.gz";
+    sources = {
+      x86_64-linux = {
+        sha256Hash = "sha256-gcVlZzJ1/euSsKVrmYLXHt1Ym2kNghTzIk6crZXhGKQ=";
+        url = "https://edgedl.me.gvt1.com/android/studio/ide-zips/2026.1.4.4/android-studio-quail4-canary4-linux.tar.gz";
+      };
+      aarch64-darwin = {
+        sha256Hash = "sha256-lEgZnmRbMNZ9HKC5JtjSo01MLX5hCFp7CvV67eKHGr0=";
+        url = "https://edgedl.me.gvt1.com/android/studio/install/2026.1.4.4/android-studio-quail4-canary4-mac_arm.dmg";
+      };
+    };
   };
 in
 {
diff --git a/pkgs/applications/editors/android-studio/linux.nix b/pkgs/applications/editors/android-studio/linux.nix
new file mode 100644
index 000000000000..7a79ab2d3bd9
--- /dev/null
+++ b/pkgs/applications/editors/android-studio/linux.nix
@@ -0,0 +1,321 @@
+{
+  channel,
+  pname,
+  version,
+  sources,
+  meta,
+}:
+
+{
+  alsa-lib,
+  runtimeShell,
+  buildFHSEnv,
+  cacert,
+  coreutils,
+  dbus,
+  e2fsprogs,
+  expat,
+  fetchurl,
+  findutils,
+  file,
+  fontsConf,
+  git,
+  gnugrep,
+  gnused,
+  gnutar,
+  gtk3,
+  glib,
+  gzip,
+  fontconfig,
+  freetype,
+  libbsd,
+  libpulseaudio,
+  libGL,
+  libdrm,
+  libpng,
+  libuuid,
+  libsecret,
+  libx11,
+  libxcb,
+  libxkbcommon,
+  mesa-demos,
+  libxcb-wm,
+  libxcb-render-util,
+  libxcb-keysyms,
+  libxcb-image,
+  libxcb-cursor,
+  libxkbfile,
+  libxcomposite,
+  libxcursor,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxi,
+  libxrandr,
+  libxrender,
+  libxtst,
+  makeWrapper,
+  ncurses5,
+  nspr,
+  nss_latest,
+  pciutils,
+  pkgsi686Linux,
+  ps,
+  setxkbmap,
+  lib,
+  stdenv,
+  systemd,
+  unzip,
+  usbutils,
+  which,
+  runCommand,
+  wayland,
+  xkeyboard_config,
+  libsm,
+  libice,
+  zlib,
+  makeDesktopItem,
+  tiling_wm, # if we are using a tiling wm, need to set _JAVA_AWT_WM_NONREPARENTING in wrapper
+  androidenv,
+
+  forceWayland ? false,
+}:
+
+let
+  filename = "android-studio-${version}-linux.tar.gz";
+  source = sources.${stdenv.hostPlatform.system};
+
+  androidStudio = stdenv.mkDerivation {
+    pname = "${pname}-unwrapped";
+    inherit version;
+
+    src = fetchurl {
+      inherit (source) url;
+      sha256 = source.sha256Hash;
+    };
+
+    nativeBuildInputs = [
+      unzip
+      makeWrapper
+    ];
+
+    # Causes the shebangs in interpreter scripts deployed to mobile devices to be patched, which Android does not understand
+    dontPatchShebangs = true;
+
+    installPhase = ''
+      cp -r . $out
+      wrapProgram $out/bin/studio \
+        --set-default JAVA_HOME "$out/jbr" \
+        --set ANDROID_EMULATOR_USE_SYSTEM_LIBS 1 \
+        --set QT_XKB_CONFIG_ROOT "${xkeyboard_config}/share/X11/xkb" \
+        ${lib.optionalString tiling_wm "--set _JAVA_AWT_WM_NONREPARENTING 1"} \
+        --set FONTCONFIG_FILE ${fontsConf} \
+        --prefix PATH : "${
+          lib.makeBinPath [
+
+            # Checked in studio.sh
+            coreutils
+            findutils
+            gnugrep
+            which
+            gnused
+
+            # For Android emulator
+            file
+            mesa-demos
+            pciutils
+            setxkbmap
+
+            # Used during setup wizard
+            gnutar
+            gzip
+
+            # Runtime stuff
+            git
+            ps
+            usbutils
+            libsecret
+          ]
+        }" \
+        --prefix LD_LIBRARY_PATH : "${
+          lib.makeLibraryPath [
+
+            # Crash at startup without these
+            fontconfig
+            freetype
+            libxext
+            libxi
+            libxrender
+            libxtst
+            libsecret
+
+            # No crash, but attempted to load at startup
+            e2fsprogs
+
+            # Gradle wants libstdc++.so.6
+            (lib.getLib stdenv.cc.cc)
+            # mksdcard wants 32 bit libstdc++.so.6
+            pkgsi686Linux.stdenv.cc.cc.lib
+
+            # aapt wants libz.so.1
+            zlib
+            pkgsi686Linux.zlib
+            # Support multiple monitors
+            libxrandr
+
+            # For Android emulator
+            alsa-lib
+            dbus
+            expat
+            libbsd
+            libpulseaudio
+            libuuid
+            libx11
+            libxcb
+            libxkbcommon
+            libxcb-wm
+            libxcb-render-util
+            libxcb-keysyms
+            libxcb-image
+            libxcb-cursor
+            libice
+            libsm
+            libxkbfile
+            libxcomposite
+            libxcursor
+            libxdamage
+            libxfixes
+            libGL
+            libdrm
+            libpng
+            nspr
+            nss_latest
+            systemd
+
+            # For GTKLookAndFeel
+            gtk3
+            glib
+
+            # For wayland support
+            wayland
+          ]
+        }" \
+        ${lib.optionalString forceWayland "--add-flags -Dawt.toolkit.name=WLToolkit"}
+
+      # AS launches LLDBFrontend with a custom LD_LIBRARY_PATH
+      wrapProgram $(find $out -name LLDBFrontend) --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          ncurses5
+          zlib
+        ]
+      }"
+    '';
+    meta.mainProgram = "studio";
+  };
+
+  desktopItem = makeDesktopItem {
+    name = pname;
+    exec = pname;
+    icon = pname;
+    desktopName = "Android Studio (${channel} channel)";
+    comment = "The official Android IDE";
+    categories = [
+      "Development"
+      "IDE"
+    ];
+    startupNotify = true;
+    startupWMClass = "jetbrains-studio";
+  };
+
+  # Android Studio downloads prebuilt binaries as part of the SDK. These tools
+  # (e.g. `mksdcard`) have `/lib/ld-linux.so.2` set as the interpreter. An FHS
+  # environment is used as a work around for that.
+  fhsEnv = buildFHSEnv {
+    pname = "${pname}-fhs-env";
+    inherit version;
+    multiPkgs = pkgs: [
+      ncurses5
+
+      # Flutter can only search for certs Fedora-way.
+      (runCommand "fedoracert" { } ''
+        mkdir -p $out/etc/pki/tls/
+        ln -s ${cacert}/etc/ssl/certs $out/etc/pki/tls/certs
+      '')
+    ];
+  };
+  mkAndroidStudioWrapper =
+    {
+      androidStudio,
+      androidSdk ? null,
+    }:
+    runCommand "${pname}-${version}"
+      {
+        inherit pname version;
+        startScript =
+          let
+            hasAndroidSdk = androidSdk != null;
+            androidHome = lib.optionalString hasAndroidSdk "${androidSdk}/libexec/android-sdk";
+          in
+          ''
+            #!${runtimeShell}
+            ${lib.optionalString hasAndroidSdk ''
+              echo "=== nixpkgs Android Studio wrapper" >&2
+
+              # Default ANDROID_HOME to the packaged one, if not provided.
+              ANDROID_HOME="''${ANDROID_HOME-${androidHome}}"
+
+              if [ -d "$ANDROID_HOME" ]; then
+                export ANDROID_HOME
+                echo "  - ANDROID_HOME=$ANDROID_HOME" >&2
+
+                # Legacy compatibility.
+                export ANDROID_SDK_ROOT="$ANDROID_HOME"
+
+                # See if we can export ANDROID_NDK_ROOT too.
+                ANDROID_NDK_ROOT="$ANDROID_SDK_ROOT/ndk-bundle"
+                if [ ! -d "$ANDROID_NDK_ROOT" ]; then
+                  ANDROID_NDK_ROOT="$(ls "$ANDROID_SDK_ROOT/ndk/"* 2>/dev/null | head -n1)"
+                fi
+
+                if [ -d "$ANDROID_NDK_ROOT" ]; then
+                  export ANDROID_NDK_ROOT
+                  echo "  - ANDROID_NDK_ROOT=$ANDROID_NDK_ROOT" >&2
+                else
+                  unset ANDROID_NDK_ROOT
+                fi
+              else
+                unset ANDROID_HOME
+                unset ANDROID_SDK_ROOT
+              fi
+            ''}
+            exec ${lib.getExe fhsEnv} ${lib.getExe androidStudio} "$@"
+          '';
+        preferLocalBuild = true;
+        allowSubstitutes = false;
+        passthru =
+          let
+            withSdk = androidSdk: mkAndroidStudioWrapper { inherit androidStudio androidSdk; };
+          in
+          {
+            unwrapped = androidStudio;
+            full = withSdk androidenv.androidPkgs.androidsdk;
+            inherit withSdk;
+            sdk = androidSdk;
+            updateScript = [
+              ./update.sh
+              "${channel}"
+            ];
+          };
+        inherit meta;
+      }
+      ''
+        mkdir -p $out/{bin,share/pixmaps}
+
+        echo -n "$startScript" > $out/bin/${pname}
+        chmod +x $out/bin/${pname}
+
+        ln -s ${androidStudio}/bin/studio.png $out/share/pixmaps/${pname}.png
+        ln -s ${desktopItem}/share/applications $out/share/applications
+      '';
+in
+mkAndroidStudioWrapper { inherit androidStudio; }
diff --git a/pkgs/applications/editors/android-studio/update.sh b/pkgs/applications/editors/android-studio/update.sh
index 89839334ad2b..6e76d68e16f7 100755
--- a/pkgs/applications/editors/android-studio/update.sh
+++ b/pkgs/applications/editors/android-studio/update.sh
@@ -1,10 +1,14 @@
 #! /usr/bin/env nix-shell
-#! nix-shell -I nixpkgs=./. -i bash -p jq nix-prefetch-scripts
+#! nix-shell -I nixpkgs=./. -i bash -p jq
 
 set -euo pipefail
 
 DEFAULT_NIX="$(realpath "./pkgs/applications/editors/android-studio/default.nix")"
 RELEASES_JSON="$(curl --silent -L https://jb.gg/android-studio-releases-list.json)"
+PLATFORMS=(
+    "x86_64-linux|-linux.tar.gz"
+    "aarch64-darwin|-mac_arm.dmg"
+)
 
 # Available channels: Release/Patch (stable), Beta, Canary
 getLatest() {
@@ -15,7 +19,8 @@ getLatest() {
         "beta") local select='.channel == "Beta" or .channel == "RC"' ;;
         *) local select=".channel == \"${channel^}\"" ;;
     esac
-    local result="$(echo "$RELEASES_JSON" \
+    local result
+    result="$(echo "$RELEASES_JSON" \
         | jq -r ".content.item[] | select(${select}) | [.version, (${attribute})] | join(\" \")" \
         | sort --version-sort \
         | cut -d' ' -f 2- \
@@ -31,31 +36,52 @@ getLatest() {
 
 updateChannel() {
     local channel="$1"
-    local latestVersion="$(getLatest ".version" "$channel")"
+    local latestVersion
+    latestVersion="$(getLatest ".version" "$channel")"
 
-    local localVersion="$(nix --extra-experimental-features nix-command eval --raw --file . androidStudioPackages."${channel}".version)"
+    local localVersion
+    localVersion="$(nix --extra-experimental-features nix-command eval --raw --file . androidStudioPackages."${channel}".version)"
     if [[ "${latestVersion}" == "${localVersion}" ]]; then
         echo "$channel is already up to date at $latestVersion"
         return 0
     fi
     echo "updating $channel from $localVersion to $latestVersion"
 
-    local latestUrl="$(getLatest "[.download[] | select(.link | endswith(\"-linux.tar.gz\"))][0].link" "$channel")"
-    local latestHash="$(getLatest "[.download[] | select(.link | endswith(\"-linux.tar.gz\"))][0].checksum" "$channel")"
+    local platformSpec
+    local replacements=()
+    for platformSpec in "${PLATFORMS[@]}"; do
+        local system="${platformSpec%%|*}"
+        local suffix="${platformSpec#*|}"
+        local latestUrl
+        latestUrl="$(getLatest "[.download[] | select(.link | endswith(\"${suffix}\"))][0].link" "$channel")"
+        local latestHash
+        latestHash="$(getLatest "[.download[] | select(.link | endswith(\"${suffix}\"))][0].checksum" "$channel")"
 
-    if [[ "$latestUrl" != https://edgedl.me.gvt1.com/android/studio/* ]]; then
-        echo "URL '$latestUrl' had an unexpected value, maybe the server changed?" >&2
-        exit 1
-    fi
+        if [[ "$latestUrl" != https://edgedl.me.gvt1.com/android/studio/* ]]; then
+            echo "URL '$latestUrl' had an unexpected value, maybe the server changed?" >&2
+            exit 1
+        fi
 
-    local latestSri="$(nix --extra-experimental-features nix-command hash convert --from base16 --hash-algo sha256 "$latestHash")"
-    local localUrl="$(nix --extra-experimental-features nix-command eval --json --file . androidStudioPackages."${channel}".unwrapped.src.drvAttrs.urls | jq -r '.[0]')"
-    local localHash="$(nix --extra-experimental-features nix-command eval --raw --file . androidStudioPackages."${channel}".unwrapped.src.drvAttrs.outputHash)"
-    sed -i "s~${localHash}~${latestSri}~g" "${DEFAULT_NIX}"
+        local latestSri
+        latestSri="$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$latestHash")"
+        local localUrl
+        localUrl="$(nix --extra-experimental-features nix-command eval --system "$system" --json --file . androidStudioPackages."${channel}".unwrapped.src.drvAttrs.urls | jq -r '.[0]')"
+        local localHash
+        localHash="$(nix --extra-experimental-features nix-command eval --system "$system" --raw --file . androidStudioPackages."${channel}".unwrapped.src.drvAttrs.outputHash)"
+        replacements+=("${localHash}|${latestSri}")
+        replacements+=("${localUrl}|${latestUrl}")
+    done
+
+    local replacement
+    for replacement in "${replacements[@]}"; do
+        local oldValue="${replacement%%|*}"
+        local newValue="${replacement#*|}"
+        sed -i "s~${oldValue}~${newValue}~g" "${DEFAULT_NIX}"
+    done
 
     # Match the formatting of default.nix: `version = "2021.3.1.14"; # "Android Studio Dolphin (2021.3.1) Beta 5"`
-    local versionString="${latestVersion}\"; # \"$(getLatest ".name" "${channel}")\""
-    sed -i "s~${localUrl}~${latestUrl}~g" "${DEFAULT_NIX}"
+    local versionString
+    versionString="${latestVersion}\"; # \"$(getLatest ".name" "${channel}")\""
     sed -i "s~${localVersion}.*~${versionString}~g" "${DEFAULT_NIX}"
     echo "updated ${channel} to ${latestVersion}" >&2
 }
