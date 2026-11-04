From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] qq: split platform builds and make components overridable
Date: Wed, 04 Nov 2026 17:02:07 +0000
Message-ID: <583236.patch.c35c6b784b33@nixpkgs.nixlore.dev>
In-Reply-To: <583236@nixpkgs.nixlore.dev>
References: <583236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583236/commits/c35c6b784b333ce9d68ff8811d489ac6ccd63c1c
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qq/qq/darwin.nix        |  30 +++
 pkgs/by-name/qq/qq/linux.nix         | 114 +++++++++++
 pkgs/by-name/qq/qq/package.nix       | 271 +++++++--------------------
 pkgs/by-name/qq/qq/version-config.sh |  47 +++++
 4 files changed, 254 insertions(+), 208 deletions(-)
 create mode 100644 pkgs/by-name/qq/qq/darwin.nix
 create mode 100644 pkgs/by-name/qq/qq/linux.nix
 create mode 100644 pkgs/by-name/qq/qq/version-config.sh

diff --git a/pkgs/by-name/qq/qq/darwin.nix b/pkgs/by-name/qq/qq/darwin.nix
new file mode 100644
index 000000000000..8a6b1b20c192
--- /dev/null
+++ b/pkgs/by-name/qq/qq/darwin.nix
@@ -0,0 +1,30 @@
+{
+  stdenv,
+  undmg,
+
+  pname,
+  passthru,
+  meta,
+  ...
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  inherit pname;
+  inherit (finalAttrs.passthru.source) version;
+  inherit (finalAttrs.passthru) src;
+
+  nativeBuildInputs = [ undmg ];
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -a QQ.app $out/Applications
+
+    runHook postInstall
+  '';
+
+  passthru = passthru finalAttrs;
+  meta = meta finalAttrs;
+})
diff --git a/pkgs/by-name/qq/qq/linux.nix b/pkgs/by-name/qq/qq/linux.nix
new file mode 100644
index 000000000000..ecd12ab1100f
--- /dev/null
+++ b/pkgs/by-name/qq/qq/linux.nix
@@ -0,0 +1,114 @@
+{
+  lib,
+  stdenv,
+  autoPatchelfHook,
+  makeShellWrapper,
+  wrapGAppsHook3,
+  dpkg,
+  writeShellScript,
+
+  alsa-lib,
+  at-spi2-core,
+  cups,
+  glib,
+  gtk3,
+  libdrm,
+  libpulseaudio,
+  libgcrypt,
+  libkrb5,
+  libgbm,
+  nss,
+  libxdamage,
+  libssh2,
+  libGL,
+  libuuid,
+  libayatana-appindicator,
+  libnotify,
+  systemdLibs,
+
+  pname,
+  passthru,
+  meta,
+  commandLineArgs,
+  disableAutoUpdate,
+  ...
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  inherit pname;
+  inherit (finalAttrs.passthru.source) version;
+  inherit (finalAttrs.passthru) src;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeShellWrapper
+    wrapGAppsHook3
+    dpkg
+  ];
+
+  buildInputs = [
+    alsa-lib
+    at-spi2-core
+    cups
+    glib
+    gtk3
+    libdrm
+    libpulseaudio
+    libgcrypt
+    libkrb5
+    libgbm
+    nss
+    libxdamage
+  ];
+
+  dontWrapGApps = true;
+
+  runtimeDependencies = map lib.getLib [
+    systemdLibs
+    libkrb5
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp -r opt $out/opt
+    cp -r usr/share $out/share
+    substituteInPlace $out/share/applications/qq.desktop \
+      --replace-fail "Exec=/opt/QQ/qq" "Exec=qq" \
+      --replace-fail "Icon=/usr/share/icons/hicolor/512x512/apps/qq.png" "Icon=qq"
+    makeShellWrapper $out/opt/QQ/qq $out/bin/qq \
+      --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH" \
+      --prefix LD_PRELOAD : "${lib.makeLibraryPath [ libssh2 ]}/libssh2.so.1" \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          libGL
+          libuuid
+        ]
+      }" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
+      --add-flags ${lib.escapeShellArg commandLineArgs} \
+      "''${gappsWrapperArgs[@]}" ${lib.optionalString disableAutoUpdate ''
+        \
+        --set INTERNAL_VERSION "$(sed -n 's/.*"version"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' $out/opt/QQ/resources/app/package.json)" \
+        --run '${finalAttrs.passthru.versionConfigScript} || true'
+      ''}
+
+    # https://aur.archlinux.org/cgit/aur.git/commit/?h=linuxqq&id=f7644776ee62fa20e5eb30d0b1ba832513c77793
+    rm -r $out/opt/QQ/resources/app/libssh2.so.1
+
+    # https://github.com/microcai/gentoo-zh/commit/06ad5e702327adfe5604c276635ae8a373f7d29e
+    ln -s ${libayatana-appindicator}/lib/libayatana-appindicator3.so \
+      $out/opt/QQ/libappindicator3.so
+
+    ln -s ${libnotify}/lib/libnotify.so \
+      $out/opt/QQ/libnotify.so
+
+    runHook postInstall
+  '';
+
+  passthru = passthru finalAttrs // {
+    versionConfigScript = writeShellScript "qq-version-config.sh" (lib.readFile ./version-config.sh);
+  };
+  meta = meta finalAttrs;
+})
diff --git a/pkgs/by-name/qq/qq/package.nix b/pkgs/by-name/qq/qq/package.nix
index 4778c679459a..f40ee730f8e3 100644
--- a/pkgs/by-name/qq/qq/package.nix
+++ b/pkgs/by-name/qq/qq/package.nix
@@ -1,85 +1,81 @@
 {
-  alsa-lib,
-  libuuid,
-  cups,
-  dpkg,
-  cacert,
+  lib,
+  stdenv,
+  runCommandLocal,
   curl,
+  cacert,
   jq,
+
+  undmg,
+  autoPatchelfHook,
+  dpkg,
+  makeShellWrapper,
+  wrapGAppsHook3,
+  writeShellScript,
+
+  alsa-lib,
+  at-spi2-core,
+  cups,
   glib,
-  libssh2,
   gtk3,
-  lib,
+  libGL,
   libayatana-appindicator,
   libdrm,
+  libgbm,
   libgcrypt,
   libkrb5,
   libnotify,
-  libgbm,
   libpulseaudio,
-  libGL,
-  nss,
+  libssh2,
+  libuuid,
   libxdamage,
+  nss,
   systemdLibs,
-  runCommandLocal,
-  stdenv,
-  undmg,
-  at-spi2-core,
-  autoPatchelfHook,
-  writeShellScript,
-  makeShellWrapper,
-  wrapGAppsHook3,
+
   commandLineArgs ? "",
   disableAutoUpdate ? true,
-}:
+}@args:
 
 let
-  fetchqq =
-    {
-      url,
-      hash,
-    }:
-    runCommandLocal (baseNameOf url)
-      {
-        outputHash = hash;
-        outputHashMode = "flat";
-        nativeBuildInputs = [
-          curl
-          jq
-          cacert
-        ];
-      }
-      ''
-        # https://github.com/flathub/com.qq.QQ/issues/274#issuecomment-5512982615
-        signedUrl=$(
-          curl -fsS --retry 3 -X POST "https://im.qq.com/http2rpc/gotrpc/noauth/trpc.qqntv2.urlsign.UrlSign/GetSign" \
-            -H "Content-Type: application/json" \
-            -H 'x-oidb: {"uint32_command":"0x9b8e","uint32_service_type":1}' \
-            -d "{\"url\":\"${url}\"}" | jq -er '.data.url'
-        )
-        curl -fL --retry 3 -o "$out" "$signedUrl"
-      '';
-  sources = import ./sources.nix { };
-  source =
-    sources.${stdenv.hostPlatform.system}
-      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-  pname = "qq";
-  version = source.version;
-  src = fetchqq {
-    inherit (source) url hash;
-  };
-  passthru = {
+  passthru = finalAttrs: {
+    sources = import ./sources.nix { };
+    source =
+      finalAttrs.passthru.sources.${stdenv.hostPlatform.system}
+        or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+    src = with finalAttrs.passthru; fetchqq source.url source.hash;
+
+    fetchqq =
+      url: hash:
+      runCommandLocal (baseNameOf url)
+        {
+          outputHash = hash;
+          outputHashMode = "flat";
+          nativeBuildInputs = [
+            curl
+            jq
+            cacert
+          ];
+        }
+        ''
+          # https://github.com/flathub/com.qq.QQ/issues/274#issuecomment-5512982615
+          signedUrl=$(
+            curl -fsS --retry 3 -X POST "https://im.qq.com/http2rpc/gotrpc/noauth/trpc.qqntv2.urlsign.UrlSign/GetSign" \
+              -H "Content-Type: application/json" \
+              -H 'x-oidb: {"uint32_command":"0x9b8e","uint32_service_type":1}' \
+              -d "{\"url\":\"${url}\"}" | jq -er '.data.url'
+          )
+          curl -fL --retry 3 -o "$out" "$signedUrl"
+        '';
+
     # nixpkgs-update: no auto update
     updateScript = ./update.sh;
   };
-  meta = {
+
+  meta = finalAttrs: {
     homepage = "https://im.qq.com/index/";
     description = "Messaging app";
-    platforms = [
-      "aarch64-darwin"
-      "aarch64-linux"
-      "x86_64-linux"
-    ];
+    platforms = lib.attrNames finalAttrs.passthru.sources;
     license = lib.licenses.unfree;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [
@@ -89,156 +85,15 @@ let
       ryan4yin
     ];
   };
-in
-if stdenv.hostPlatform.isDarwin then
-  stdenv.mkDerivation {
-    inherit
-      pname
-      version
-      src
-      passthru
-      meta
-      ;
 
-    nativeBuildInputs = [ undmg ];
-    sourceRoot = ".";
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/Applications
-      cp -a QQ.app $out/Applications
-
-      runHook postInstall
-    '';
-  }
-else
-  stdenv.mkDerivation {
+  args' = args // {
+    pname = "qq";
     inherit
-      pname
-      version
-      src
+      commandLineArgs
+      disableAutoUpdate
       passthru
       meta
       ;
-
-    nativeBuildInputs = [
-      autoPatchelfHook
-      makeShellWrapper
-      wrapGAppsHook3
-      dpkg
-    ];
-
-    buildInputs = [
-      alsa-lib
-      at-spi2-core
-      cups
-      glib
-      gtk3
-      libdrm
-      libpulseaudio
-      libgcrypt
-      libkrb5
-      libgbm
-      nss
-      libxdamage
-    ];
-
-    dontWrapGApps = true;
-
-    runtimeDependencies = map lib.getLib [
-      systemdLibs
-      libkrb5
-    ];
-
-    installPhase =
-      let
-        versionConfigScript = writeShellScript "qq-version-config.sh" ''
-          set -e
-
-          if [[ -z "$INTERNAL_VERSION" ]]; then
-            echo "INTERNAL_VERSION is not set, skipping version config management"
-            exit 0
-          fi
-
-          CONFIG_PATH="$HOME/.config/QQ/versions/config.json"
-          CONFIG_DIR="$(dirname "$CONFIG_PATH")"
-
-          if [[ ! -f "$CONFIG_PATH" ]]; then
-            if [[ ! -d "$CONFIG_DIR" ]]; then
-              echo "Creating QQ version config directory at $CONFIG_DIR"
-              mkdir -p "$CONFIG_DIR"
-            fi
-          else
-            baseVersion=$(sed -n 's/.*"baseVersion"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' "$CONFIG_PATH")
-            currentVersion=$(sed -n 's/.*"curVersion"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' "$CONFIG_PATH")
-
-            # Here we assert that the buildId is the same as baseVersion's buildId and skip checking it separately
-            if [[ "$baseVersion" == "$INTERNAL_VERSION" && "$currentVersion" == "$INTERNAL_VERSION" ]]; then
-              echo "Version config file already up to date"
-
-              if [[ -w "$CONFIG_PATH" ]]; then
-                echo "Making existing version config file read-only"
-                chmod u-w "$CONFIG_PATH"
-              fi
-
-              exit 0
-            fi
-
-            if [[ ! -w "$CONFIG_PATH" ]]; then
-              echo "Making existing version config file writable temporarily"
-              chmod u+w "$CONFIG_PATH"
-            fi
-          fi
-
-          cat > "$CONFIG_PATH" << EOF
-          {
-            "_comment": "This file is managed by the qq-version-config.sh to disable auto updates, do not edit it manually. Set the `disableAutoUpdate` option to false to disable this behavior.",
-            "baseVersion": "$INTERNAL_VERSION",
-            "curVersion": "$INTERNAL_VERSION",
-            "buildId": "''${INTERNAL_VERSION##*-}"
-          }
-          EOF
-
-          chmod u-w "$CONFIG_PATH"
-        '';
-      in
-      ''
-        runHook preInstall
-
-        mkdir -p $out/bin
-        cp -r opt $out/opt
-        cp -r usr/share $out/share
-        substituteInPlace $out/share/applications/qq.desktop \
-          --replace-fail "Exec=/opt/QQ/qq" "Exec=qq" \
-          --replace-fail "Icon=/usr/share/icons/hicolor/512x512/apps/qq.png" "Icon=qq"
-        makeShellWrapper $out/opt/QQ/qq $out/bin/qq \
-          --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH" \
-          --prefix LD_PRELOAD : "${lib.makeLibraryPath [ libssh2 ]}/libssh2.so.1" \
-          --prefix LD_LIBRARY_PATH : "${
-            lib.makeLibraryPath [
-              libGL
-              libuuid
-            ]
-          }" \
-          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
-          --add-flags ${lib.escapeShellArg commandLineArgs} \
-          "''${gappsWrapperArgs[@]}" ${lib.optionalString disableAutoUpdate ''
-            \
-            --set INTERNAL_VERSION "$(sed -n 's/.*"version"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' $out/opt/QQ/resources/app/package.json)" \
-            --run '${versionConfigScript} || true'
-          ''}
-
-        # https://aur.archlinux.org/cgit/aur.git/commit/?h=linuxqq&id=f7644776ee62fa20e5eb30d0b1ba832513c77793
-        rm -r $out/opt/QQ/resources/app/libssh2.so.1
-
-        # https://github.com/microcai/gentoo-zh/commit/06ad5e702327adfe5604c276635ae8a373f7d29e
-        ln -s ${libayatana-appindicator}/lib/libayatana-appindicator3.so \
-          $out/opt/QQ/libappindicator3.so
-
-        ln -s ${libnotify}/lib/libnotify.so \
-          $out/opt/QQ/libnotify.so
-
-        runHook postInstall
-      '';
-  }
+  };
+in
+if stdenv.hostPlatform.isDarwin then import ./darwin.nix args' else import ./linux.nix args'
diff --git a/pkgs/by-name/qq/qq/version-config.sh b/pkgs/by-name/qq/qq/version-config.sh
new file mode 100644
index 000000000000..8bfd3994ab06
--- /dev/null
+++ b/pkgs/by-name/qq/qq/version-config.sh
@@ -0,0 +1,47 @@
+set -e
+
+if [[ -z "$INTERNAL_VERSION" ]]; then
+  echo "INTERNAL_VERSION is not set, skipping version config management"
+  exit 0
+fi
+
+CONFIG_PATH="$HOME/.config/QQ/versions/config.json"
+CONFIG_DIR="$(dirname "$CONFIG_PATH")"
+
+if [[ ! -f "$CONFIG_PATH" ]]; then
+  if [[ ! -d "$CONFIG_DIR" ]]; then
+    echo "Creating QQ version config directory at $CONFIG_DIR"
+    mkdir -p "$CONFIG_DIR"
+  fi
+else
+  baseVersion=$(sed -n 's/.*"baseVersion"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' "$CONFIG_PATH")
+  currentVersion=$(sed -n 's/.*"curVersion"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' "$CONFIG_PATH")
+
+  # Here we assert that the buildId is the same as baseVersion's buildId and skip checking it separately
+  if [[ "$baseVersion" == "$INTERNAL_VERSION" && "$currentVersion" == "$INTERNAL_VERSION" ]]; then
+    echo "Version config file already up to date"
+
+    if [[ -w "$CONFIG_PATH" ]]; then
+      echo "Making existing version config file read-only"
+      chmod u-w "$CONFIG_PATH"
+    fi
+
+    exit 0
+  fi
+
+  if [[ ! -w "$CONFIG_PATH" ]]; then
+    echo "Making existing version config file writable temporarily"
+    chmod u+w "$CONFIG_PATH"
+  fi
+fi
+
+cat > "$CONFIG_PATH" << EOF
+{
+  "_comment": "This file is managed by the qq-version-config.sh to disable auto updates, do not edit it manually. Set the `disableAutoUpdate` option to false to disable this behavior.",
+  "baseVersion": "$INTERNAL_VERSION",
+  "curVersion": "$INTERNAL_VERSION",
+  "buildId": "${INTERNAL_VERSION##*-}"
+}
+EOF
+
+chmod u-w "$CONFIG_PATH"
