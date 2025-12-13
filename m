From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qq: add versionConfigScript to disable auto update
Date: Sat, 13 Dec 2025 11:13:13 +0000
Message-ID: <470408.patch.6881f9b63f8d@nixpkgs.nixlore.dev>
In-Reply-To: <470408@nixpkgs.nixlore.dev>
References: <470408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470408/commits/6881f9b63f8dd3d330d8ab329f6285d96a834d42
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 82fae80081c50ed1fd78e3d3c9cb879160ccdebb)
---
 pkgs/by-name/qq/qq/package.nix | 132 ++++++++++++++++++++++++---------
 1 file changed, 95 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/qq/qq/package.nix b/pkgs/by-name/qq/qq/package.nix
index b96313a53e87..5677c6e288c4 100644
--- a/pkgs/by-name/qq/qq/package.nix
+++ b/pkgs/by-name/qq/qq/package.nix
@@ -24,9 +24,11 @@
   vips,
   at-spi2-core,
   autoPatchelfHook,
+  writeShellScript,
   makeShellWrapper,
   wrapGAppsHook3,
   commandLineArgs ? "",
+  disableAutoUpdate ? true,
 }:
 
 let
@@ -121,41 +123,97 @@ else
       libkrb5
     ];
 
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/bin
-      cp -r opt $out/opt
-      cp -r usr/share $out/share
-      substituteInPlace $out/share/applications/qq.desktop \
-        --replace-fail "/opt/QQ/qq" "$out/bin/qq" \
-        --replace-fail "/usr/share" "$out/share"
-      makeShellWrapper $out/opt/QQ/qq $out/bin/qq \
-        --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH" \
-        --prefix LD_PRELOAD : "${lib.makeLibraryPath [ libssh2 ]}/libssh2.so.1" \
-        --prefix LD_LIBRARY_PATH : "${
-          lib.makeLibraryPath [
-            libGL
-            libuuid
-          ]
-        }" \
-        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
-        --add-flags ${lib.escapeShellArg commandLineArgs} \
-        "''${gappsWrapperArgs[@]}"
-
-      # Remove bundled libraries
-      rm -r $out/opt/QQ/resources/app/sharp-lib
-
-      # https://aur.archlinux.org/cgit/aur.git/commit/?h=linuxqq&id=f7644776ee62fa20e5eb30d0b1ba832513c77793
-      rm -r $out/opt/QQ/resources/app/libssh2.so.1
-
-      # https://github.com/microcai/gentoo-zh/commit/06ad5e702327adfe5604c276635ae8a373f7d29e
-      ln -s ${libayatana-appindicator}/lib/libayatana-appindicator3.so \
-        $out/opt/QQ/libappindicator3.so
-
-      ln -s ${libnotify}/lib/libnotify.so \
-        $out/opt/QQ/libnotify.so
-
-      runHook postInstall
-    '';
+    installPhase =
+      let
+        versionConfigScript = writeShellScript "qq-version-config.sh" ''
+          set -e
+
+          if [[ -z "$INTERNAL_VERSION" ]]; then
+            echo "INTERNAL_VERSION is not set, skipping version config management"
+            exit 0
+          fi
+
+          CONFIG_PATH="$HOME/.config/QQ/versions/config.json"
+          CONFIG_DIR="$(dirname "$CONFIG_PATH")"
+
+          if [[ ! -f "$CONFIG_PATH" ]]; then
+            if [[ ! -d "$CONFIG_DIR" ]]; then
+              echo "Creating QQ version config directory at $CONFIG_DIR"
+              mkdir -p "$CONFIG_DIR"
+            fi
+          else
+            baseVersion=$(sed -n 's/.*"baseVersion"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' "$CONFIG_PATH")
+            currentVersion=$(sed -n 's/.*"curVersion"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' "$CONFIG_PATH")
+
+            # Here we assert that the buildId is the same as baseVersion's buildId and skip checking it separately
+            if [[ "$baseVersion" == "$INTERNAL_VERSION" && "$currentVersion" == "$INTERNAL_VERSION" ]]; then
+              echo "Version config file already up to date"
+
+              if [[ -w "$CONFIG_PATH" ]]; then
+                echo "Making existing version config file read-only"
+                chmod u-w "$CONFIG_PATH"
+              fi
+
+              exit 0
+            fi
+
+            if [[ ! -w "$CONFIG_PATH" ]]; then
+              echo "Making existing version config file writable temporarily"
+              chmod u+w "$CONFIG_PATH"
+            fi
+          fi
+
+          cat > "$CONFIG_PATH" << EOF
+          {
+            "_comment": "This file is managed by the qq-version-config.sh to disable auto updates, do not edit it manually. Set the `disableAutoUpdate` option to false to disable this behavior.",
+            "baseVersion": "$INTERNAL_VERSION",
+            "curVersion": "$INTERNAL_VERSION",
+            "buildId": "''${INTERNAL_VERSION##*-}"
+          }
+          EOF
+
+          chmod u-w "$CONFIG_PATH"
+        '';
+      in
+      ''
+        runHook preInstall
+
+        mkdir -p $out/bin
+        cp -r opt $out/opt
+        cp -r usr/share $out/share
+        substituteInPlace $out/share/applications/qq.desktop \
+          --replace-fail "/opt/QQ/qq" "$out/bin/qq" \
+          --replace-fail "/usr/share" "$out/share"
+        makeShellWrapper $out/opt/QQ/qq $out/bin/qq \
+          --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH" \
+          --prefix LD_PRELOAD : "${lib.makeLibraryPath [ libssh2 ]}/libssh2.so.1" \
+          --prefix LD_LIBRARY_PATH : "${
+            lib.makeLibraryPath [
+              libGL
+              libuuid
+            ]
+          }" \
+          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
+          --add-flags ${lib.escapeShellArg commandLineArgs} \
+          "''${gappsWrapperArgs[@]}" ${lib.optionalString disableAutoUpdate ''
+            \
+            --set INTERNAL_VERSION "$(sed -n 's/.*"version"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' $out/opt/QQ/resources/app/package.json)" \
+            --run '${versionConfigScript} || true'
+          ''}
+
+        # Remove bundled libraries
+        rm -r $out/opt/QQ/resources/app/sharp-lib
+
+        # https://aur.archlinux.org/cgit/aur.git/commit/?h=linuxqq&id=f7644776ee62fa20e5eb30d0b1ba832513c77793
+        rm -r $out/opt/QQ/resources/app/libssh2.so.1
+
+        # https://github.com/microcai/gentoo-zh/commit/06ad5e702327adfe5604c276635ae8a373f7d29e
+        ln -s ${libayatana-appindicator}/lib/libayatana-appindicator3.so \
+          $out/opt/QQ/libappindicator3.so
+
+        ln -s ${libnotify}/lib/libnotify.so \
+          $out/opt/QQ/libnotify.so
+
+        runHook postInstall
+      '';
   }
