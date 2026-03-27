From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reaper: move to by-name
Date: Fri, 27 Mar 2026 13:35:50 +0000
Message-ID: <504105.patch.951ae289a88d@nixpkgs.nixlore.dev>
In-Reply-To: <504105@nixpkgs.nixlore.dev>
References: <504105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504105/commits/951ae289a88de804cef1a19d2c2539ff52c1b00d
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/reaper/default.nix | 159 --------------------
 pkgs/applications/audio/reaper/updater.sh  |  24 ---
 pkgs/by-name/re/reaper/package.nix         | 161 +++++++++++++++++++++
 pkgs/by-name/re/reaper/updater.sh          |  24 +++
 pkgs/top-level/all-packages.nix            |   5 -
 5 files changed, 185 insertions(+), 188 deletions(-)
 delete mode 100644 pkgs/applications/audio/reaper/default.nix
 delete mode 100755 pkgs/applications/audio/reaper/updater.sh
 create mode 100644 pkgs/by-name/re/reaper/package.nix
 create mode 100755 pkgs/by-name/re/reaper/updater.sh

diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
deleted file mode 100644
index 4ffffb59a645..000000000000
--- a/pkgs/applications/audio/reaper/default.nix
+++ /dev/null
@@ -1,159 +0,0 @@
-{
-  config,
-  lib,
-  stdenv,
-  fetchurl,
-  autoPatchelfHook,
-  makeWrapper,
-  undmg,
-
-  alsa-lib,
-  curl,
-  gtk3,
-  lame,
-  libxml2_13,
-  ffmpeg,
-  vlc,
-  xdg-utils,
-  xdotool,
-  which,
-  openssl,
-
-  jackSupport ? stdenv.hostPlatform.isLinux,
-  jackLibrary,
-  pulseaudioSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
-  libpulseaudio,
-}:
-
-let
-  url_for_platform =
-    version: arch:
-    if stdenv.hostPlatform.isDarwin then
-      "https://www.reaper.fm/files/${lib.versions.major version}.x/reaper${
-        builtins.replaceStrings [ "." ] [ "" ] version
-      }_universal.dmg"
-    else
-      "https://www.reaper.fm/files/${lib.versions.major version}.x/reaper${
-        builtins.replaceStrings [ "." ] [ "" ] version
-      }_linux_${arch}.tar.xz";
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "reaper";
-  version = "7.66";
-
-  src = fetchurl {
-    url = url_for_platform finalAttrs.version stdenv.hostPlatform.qemuArch;
-    hash =
-      if stdenv.hostPlatform.isDarwin then
-        "sha256-I+nZtcOhzlrX0xLJBxB6DE1ZtYNgMRHuutOW6MVZuMc="
-      else
-        {
-          x86_64-linux = "sha256-GMNtVql069snZzvaUrw0SEygbbnafS20HSzLdQDC6yU=";
-          aarch64-linux = "sha256-imoVxmC9oPzcl8dDtrs93/ADEB9NQFCThHZlxb8FIac=";
-        }
-        .${stdenv.hostPlatform.system};
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    which
-    autoPatchelfHook
-    xdg-utils # Required for install script
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    undmg
-  ];
-
-  sourceRoot = lib.optionalString stdenv.hostPlatform.isDarwin "Reaper.app";
-
-  buildInputs = [
-    (lib.getLib stdenv.cc.cc) # reaper and libSwell need libstdc++.so.6
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    gtk3
-    alsa-lib
-  ];
-
-  runtimeDependencies =
-    lib.optionals stdenv.hostPlatform.isLinux [
-      gtk3 # libSwell needs libgdk-3.so.0
-    ]
-    ++ lib.optional jackSupport jackLibrary
-    ++ lib.optional pulseaudioSupport libpulseaudio;
-
-  dontBuild = true;
-  dontStrip = true;
-
-  installPhase =
-    if stdenv.hostPlatform.isDarwin then
-      ''
-        runHook preInstall
-        mkdir -p "$out/Applications/Reaper.app"
-        cp -r * "$out/Applications/Reaper.app/"
-        makeWrapper "$out/Applications/Reaper.app/Contents/MacOS/REAPER" "$out/bin/reaper"
-        runHook postInstall
-      ''
-    else
-      ''
-        runHook preInstall
-
-        HOME="$out/share" XDG_DATA_HOME="$out/share" ./install-reaper.sh \
-          --install $out/opt \
-          --integrate-user-desktop
-        rm $out/opt/REAPER/uninstall-reaper.sh
-
-        # Dynamic loading of plugin dependencies does not adhere to rpath of
-        # reaper executable that gets modified with runtimeDependencies.
-        # Patching each plugin with DT_NEEDED is cumbersome and requires
-        # hardcoding of API versions of each dependency.
-        # Setting the rpath of the plugin shared object files does not
-        # seem to have an effect for some plugins.
-        # We opt for wrapping the executable with LD_LIBRARY_PATH prefix.
-        # Note that libcurl and libxml2_13 are needed for ReaPack to run.
-        wrapProgram $out/opt/REAPER/reaper \
-          --prefix PATH : "${lib.makeBinPath [ xdg-utils ]}" \
-          --prefix LD_LIBRARY_PATH : "${
-            lib.makeLibraryPath [
-              curl
-              lame
-              libxml2_13
-              ffmpeg
-              vlc
-              xdotool
-              stdenv.cc.cc
-              openssl
-            ]
-          }"
-
-        mkdir $out/bin
-        ln -s $out/opt/REAPER/reaper $out/bin/
-
-        # Avoid store path in Exec, since we already link to $out/bin
-        substituteInPlace $out/share/applications/cockos-reaper.desktop \
-          --replace-fail "Exec=\"$out/opt/REAPER/reaper\"" "Exec=reaper"
-
-        runHook postInstall
-      '';
-
-  passthru.updateScript = ./updater.sh;
-
-  meta = {
-    description = "Digital audio workstation";
-    homepage = "https://www.reaper.fm/";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-      "x86_64-darwin"
-      "aarch64-darwin"
-    ];
-    maintainers = with lib.maintainers; [
-      ilian
-      viraptor
-      pancaek
-    ];
-  };
-})
diff --git a/pkgs/applications/audio/reaper/updater.sh b/pkgs/applications/audio/reaper/updater.sh
deleted file mode 100755
index 50832c27d2fa..000000000000
--- a/pkgs/applications/audio/reaper/updater.sh
+++ /dev/null
@@ -1,24 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl common-updater-scripts
-
-set -euo pipefail
-
-reaper_ver=$(curl -Ls https://www.reaper.fm/download.php | grep -o 'Version [0-9]\.[0-9]*' | head -n1 | cut -d' ' -f2)
-
-function set_hash_for_linux() {
-  local arch=$1
-  pkg_hash=$(nix-prefetch-url https://www.reaper.fm/files/${reaper_ver%.*}.x/reaper${reaper_ver/./}_linux_$arch.tar.xz)
-  pkg_hash=$(nix --extra-experimental-features nix-command hash convert "sha256:$pkg_hash")
-  update-source-version reaper "${reaper_ver}" "$pkg_hash" --system=$arch-linux --ignore-same-version
-}
-
-function set_hash_for_darwin() {
-  local arch=$1
-  pkg_hash=$(nix-prefetch-url https://www.reaper.fm/files/${reaper_ver%.*}.x/reaper${reaper_ver/./}_universal.dmg)
-  pkg_hash=$(nix --extra-experimental-features nix-command hash convert "sha256:$pkg_hash")
-  update-source-version reaper "${reaper_ver}" "$pkg_hash" --system=$arch-darwin --ignore-same-version
-}
-
-set_hash_for_linux aarch64
-set_hash_for_linux x86_64
-set_hash_for_darwin aarch64
diff --git a/pkgs/by-name/re/reaper/package.nix b/pkgs/by-name/re/reaper/package.nix
new file mode 100644
index 000000000000..f08803a2fd44
--- /dev/null
+++ b/pkgs/by-name/re/reaper/package.nix
@@ -0,0 +1,161 @@
+{
+  config,
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  makeWrapper,
+  undmg,
+
+  alsa-lib,
+  libjack2,
+  curl,
+  gtk3,
+  lame,
+  libxml2_13,
+  ffmpeg_4-headless,
+  ffmpeg ? ffmpeg_4-headless,
+  vlc,
+  xdg-utils,
+  xdotool,
+  which,
+  openssl,
+
+  jackSupport ? stdenv.hostPlatform.isLinux,
+  jackLibrary ? libjack2, # Another option is "pipewire.jack".
+  pulseaudioSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
+  libpulseaudio,
+}:
+
+let
+  url_for_platform =
+    version: arch:
+    if stdenv.hostPlatform.isDarwin then
+      "https://www.reaper.fm/files/${lib.versions.major version}.x/reaper${
+        builtins.replaceStrings [ "." ] [ "" ] version
+      }_universal.dmg"
+    else
+      "https://www.reaper.fm/files/${lib.versions.major version}.x/reaper${
+        builtins.replaceStrings [ "." ] [ "" ] version
+      }_linux_${arch}.tar.xz";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "reaper";
+  version = "7.66";
+
+  src = fetchurl {
+    url = url_for_platform finalAttrs.version stdenv.hostPlatform.qemuArch;
+    hash =
+      if stdenv.hostPlatform.isDarwin then
+        "sha256-I+nZtcOhzlrX0xLJBxB6DE1ZtYNgMRHuutOW6MVZuMc="
+      else
+        {
+          x86_64-linux = "sha256-GMNtVql069snZzvaUrw0SEygbbnafS20HSzLdQDC6yU=";
+          aarch64-linux = "sha256-imoVxmC9oPzcl8dDtrs93/ADEB9NQFCThHZlxb8FIac=";
+        }
+        .${stdenv.hostPlatform.system};
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    which
+    autoPatchelfHook
+    xdg-utils # Required for install script
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    undmg
+  ];
+
+  sourceRoot = lib.optionalString stdenv.hostPlatform.isDarwin "Reaper.app";
+
+  buildInputs = [
+    (lib.getLib stdenv.cc.cc) # reaper and libSwell need libstdc++.so.6
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    gtk3
+    alsa-lib
+  ];
+
+  runtimeDependencies =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      gtk3 # libSwell needs libgdk-3.so.0
+    ]
+    ++ lib.optional jackSupport jackLibrary
+    ++ lib.optional pulseaudioSupport libpulseaudio;
+
+  dontBuild = true;
+  dontStrip = true;
+
+  installPhase =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        runHook preInstall
+        mkdir -p "$out/Applications/Reaper.app"
+        cp -r * "$out/Applications/Reaper.app/"
+        makeWrapper "$out/Applications/Reaper.app/Contents/MacOS/REAPER" "$out/bin/reaper"
+        runHook postInstall
+      ''
+    else
+      ''
+        runHook preInstall
+
+        HOME="$out/share" XDG_DATA_HOME="$out/share" ./install-reaper.sh \
+          --install $out/opt \
+          --integrate-user-desktop
+        rm $out/opt/REAPER/uninstall-reaper.sh
+
+        # Dynamic loading of plugin dependencies does not adhere to rpath of
+        # reaper executable that gets modified with runtimeDependencies.
+        # Patching each plugin with DT_NEEDED is cumbersome and requires
+        # hardcoding of API versions of each dependency.
+        # Setting the rpath of the plugin shared object files does not
+        # seem to have an effect for some plugins.
+        # We opt for wrapping the executable with LD_LIBRARY_PATH prefix.
+        # Note that libcurl and libxml2_13 are needed for ReaPack to run.
+        wrapProgram $out/opt/REAPER/reaper \
+          --prefix PATH : "${lib.makeBinPath [ xdg-utils ]}" \
+          --prefix LD_LIBRARY_PATH : "${
+            lib.makeLibraryPath [
+              curl
+              lame
+              libxml2_13
+              ffmpeg
+              vlc
+              xdotool
+              stdenv.cc.cc
+              openssl
+            ]
+          }"
+
+        mkdir $out/bin
+        ln -s $out/opt/REAPER/reaper $out/bin/
+
+        # Avoid store path in Exec, since we already link to $out/bin
+        substituteInPlace $out/share/applications/cockos-reaper.desktop \
+          --replace-fail "Exec=\"$out/opt/REAPER/reaper\"" "Exec=reaper"
+
+        runHook postInstall
+      '';
+
+  passthru.updateScript = ./updater.sh;
+
+  meta = {
+    description = "Digital audio workstation";
+    homepage = "https://www.reaper.fm/";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    maintainers = with lib.maintainers; [
+      ilian
+      viraptor
+      pancaek
+    ];
+  };
+})
diff --git a/pkgs/by-name/re/reaper/updater.sh b/pkgs/by-name/re/reaper/updater.sh
new file mode 100755
index 000000000000..50832c27d2fa
--- /dev/null
+++ b/pkgs/by-name/re/reaper/updater.sh
@@ -0,0 +1,24 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl common-updater-scripts
+
+set -euo pipefail
+
+reaper_ver=$(curl -Ls https://www.reaper.fm/download.php | grep -o 'Version [0-9]\.[0-9]*' | head -n1 | cut -d' ' -f2)
+
+function set_hash_for_linux() {
+  local arch=$1
+  pkg_hash=$(nix-prefetch-url https://www.reaper.fm/files/${reaper_ver%.*}.x/reaper${reaper_ver/./}_linux_$arch.tar.xz)
+  pkg_hash=$(nix --extra-experimental-features nix-command hash convert "sha256:$pkg_hash")
+  update-source-version reaper "${reaper_ver}" "$pkg_hash" --system=$arch-linux --ignore-same-version
+}
+
+function set_hash_for_darwin() {
+  local arch=$1
+  pkg_hash=$(nix-prefetch-url https://www.reaper.fm/files/${reaper_ver%.*}.x/reaper${reaper_ver/./}_universal.dmg)
+  pkg_hash=$(nix --extra-experimental-features nix-command hash convert "sha256:$pkg_hash")
+  update-source-version reaper "${reaper_ver}" "$pkg_hash" --system=$arch-darwin --ignore-same-version
+}
+
+set_hash_for_linux aarch64
+set_hash_for_linux x86_64
+set_hash_for_darwin aarch64
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index de1655db0163..f128b4fe17db 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10407,11 +10407,6 @@ with pkgs;
     withXineBackend = true;
   };
 
-  reaper = callPackage ../applications/audio/reaper {
-    jackLibrary = libjack2; # Another option is "pipewire.jack".
-    ffmpeg = ffmpeg_4-headless;
-  };
-
   rednotebook = python3Packages.callPackage ../applications/editors/rednotebook { };
 
   retroshare = libsForQt5.callPackage ../applications/networking/p2p/retroshare { };
