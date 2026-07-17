From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: don't install .pak files for wrapped Electron apps
Date: Fri, 17 Jul 2026 13:47:44 +0000
Message-ID: <542955.patch.5b68ef134c53@nixpkgs.nixlore.dev>
In-Reply-To: <542955@nixpkgs.nixlore.dev>
References: <542955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542955/commits/5b68ef134c5337892ab9557c7d9838fcc0b1deb8
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwarden-desktop/package.nix               | 2 +-
 pkgs/by-name/bl/blockbench/package.nix                      | 2 +-
 pkgs/by-name/br/breaktimer/package.nix                      | 4 +---
 pkgs/by-name/br/bruno/package.nix                           | 2 +-
 pkgs/by-name/bs/bs-manager/package.nix                      | 2 +-
 pkgs/by-name/ca/caprine/package.nix                         | 2 +-
 pkgs/by-name/ch/cheating-daddy/package.nix                  | 2 +-
 pkgs/by-name/de/deltachat-desktop/package.nix               | 2 +-
 pkgs/by-name/do/dopamine/package.nix                        | 2 +-
 pkgs/by-name/dr/drawio/package.nix                          | 2 +-
 pkgs/by-name/fa/falkor/package.nix                          | 2 +-
 pkgs/by-name/fe/feishin/package.nix                         | 5 +----
 pkgs/by-name/fi/filen-desktop/package.nix                   | 2 +-
 pkgs/by-name/fo/folia-major/package.nix                     | 2 +-
 pkgs/by-name/fr/frama-c-gui/package.nix                     | 2 +-
 pkgs/by-name/fr/freetube/package.nix                        | 2 +-
 pkgs/by-name/gi/gitify/package.nix                          | 2 +-
 pkgs/by-name/go/goofcord/package.nix                        | 2 +-
 pkgs/by-name/gr/gridtracker2/package.nix                    | 2 --
 pkgs/by-name/ht/httptoolkit/package.nix                     | 2 +-
 pkgs/by-name/ip/iptvnator/package.nix                       | 2 +-
 pkgs/by-name/iv/ivpn-ui/package.nix                         | 2 +-
 pkgs/by-name/ji/jitsi-meet-electron/package.nix             | 2 +-
 pkgs/by-name/ka/kando/package.nix                           | 2 +-
 pkgs/by-name/kn/knockoutcitylauncher/package.nix            | 2 +-
 pkgs/by-name/ko/koodo-reader/package.nix                    | 2 +-
 pkgs/by-name/ko/kopia-ui/package.nix                        | 2 +-
 pkgs/by-name/ku/kuro/package.nix                            | 2 +-
 pkgs/by-name/le/legcord/package.nix                         | 2 +-
 pkgs/by-name/lo/logseq/package.nix                          | 2 +-
 pkgs/by-name/lx/lx-music-desktop/package.nix                | 2 +-
 pkgs/by-name/ma/marktext/package.nix                        | 2 +-
 pkgs/by-name/mq/mqtt-explorer/package.nix                   | 2 +-
 pkgs/by-name/mu/mullvad-vpn/package.nix                     | 2 +-
 pkgs/by-name/ne/netron/package.nix                          | 6 +-----
 pkgs/by-name/op/openscreen/package.nix                      | 2 +-
 pkgs/by-name/pe/pear-desktop/package.nix                    | 2 +-
 pkgs/by-name/pe/penpot-desktop/package.nix                  | 6 +-----
 pkgs/by-name/po/podman-desktop/package.nix                  | 2 +-
 pkgs/by-name/re/recordly/package.nix                        | 2 +-
 pkgs/by-name/re/redisinsight/package.nix                    | 2 +-
 pkgs/by-name/ri/ride/package.nix                            | 2 +-
 pkgs/by-name/rs/rstudio/package.nix                         | 2 +-
 pkgs/by-name/sh/shiru/package.nix                           | 2 +-
 pkgs/by-name/sh/shogihome/package.nix                       | 2 +-
 pkgs/by-name/si/siyuan/package.nix                          | 2 +-
 pkgs/by-name/sl/slimevr/package.nix                         | 2 +-
 pkgs/by-name/sp/sparkle/package.nix                         | 2 +-
 pkgs/by-name/sp/splayer-next/package.nix                    | 4 ++--
 pkgs/by-name/st/stoat-desktop/package.nix                   | 2 +-
 pkgs/by-name/un/unofficial-homestuck-collection/package.nix | 2 +-
 pkgs/by-name/va/vacuum-tube/package.nix                     | 4 ++--
 pkgs/by-name/vi/vikunja/desktop.nix                         | 2 +-
 pkgs/by-name/vo/voicevox/package.nix                        | 2 +-
 pkgs/by-name/wh/whatsapp-electron/package.nix               | 2 +-
 pkgs/by-name/wi/wire-desktop/package.nix                    | 2 +-
 pkgs/by-name/yt/ytmdesktop/package.nix                      | 2 +-
 .../security/bitwarden-directory-connector/default.nix      | 2 +-
 58 files changed, 59 insertions(+), 74 deletions(-)

diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
index db41eff15180..69cbb3edfdde 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/package.nix
+++ b/pkgs/by-name/bi/bitwarden-desktop/package.nix
@@ -184,7 +184,7 @@ buildNpmPackage (finalAttrs: {
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     mkdir -p $out/opt/Bitwarden
-    cp -r apps/desktop/dist/linux-*unpacked/{locales,resources{,.pak}} $out/opt/Bitwarden
+    cp -r apps/desktop/dist/*-unpacked/resources $out/opt/Bitwarden
 
     makeWrapper '${lib.getExe electron}' "$out/bin/bitwarden" \
       --run "ulimit -c 0" \
diff --git a/pkgs/by-name/bl/blockbench/package.nix b/pkgs/by-name/bl/blockbench/package.nix
index 0fa75c7ebcc2..695f564c180f 100644
--- a/pkgs/by-name/bl/blockbench/package.nix
+++ b/pkgs/by-name/bl/blockbench/package.nix
@@ -70,7 +70,7 @@ buildNpmPackage rec {
   ''
   + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     mkdir -p $out/share/blockbench
-    cp -r dist-electron/*-unpacked/{locales,resources{,.pak}} $out/share/blockbench
+    cp -r dist-electron/*-unpacked/resources $out/share/blockbench
 
     for size in 16 32 48 64 128 256 512; do
       mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
diff --git a/pkgs/by-name/br/breaktimer/package.nix b/pkgs/by-name/br/breaktimer/package.nix
index bb6672bdb549..ae8071373375 100644
--- a/pkgs/by-name/br/breaktimer/package.nix
+++ b/pkgs/by-name/br/breaktimer/package.nix
@@ -76,10 +76,8 @@ buildNpmPackage (finalAttrs: {
     runHook preInstall
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
-    unpacked="release/linux-${lib.optionalString stdenv.hostPlatform.isAarch64 "arm64-"}unpacked"
-
     mkdir -p "$out/share/lib/breaktimer"
-    cp -r "$unpacked"/{locales,resources{,.pak}} "$out/share/lib/breaktimer"
+    cp -r release/*-unpacked/resources "$out/share/lib/breaktimer"
 
     makeWrapper '${lib.getExe electron}' "$out/bin/breaktimer" \
       --add-flags "$out/share/lib/breaktimer/resources/app.asar" \
diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
index c487d2c8a48b..6c0f820d251d 100644
--- a/pkgs/by-name/br/bruno/package.nix
+++ b/pkgs/by-name/br/bruno/package.nix
@@ -167,7 +167,7 @@ buildNpmPackage rec {
         ''
           mkdir -p $out/opt/bruno $out/bin
 
-          cp -r packages/bruno-electron/dist/linux*-unpacked/{locales,resources{,.pak}} $out/opt/bruno
+          cp -r packages/bruno-electron/dist/*-unpacked/resources $out/opt/bruno
 
           makeWrapper ${lib.getExe electron} $out/bin/bruno \
             --add-flags $out/opt/bruno/resources/app.asar \
diff --git a/pkgs/by-name/bs/bs-manager/package.nix b/pkgs/by-name/bs/bs-manager/package.nix
index 1302997b98e4..b0742f74cd2f 100644
--- a/pkgs/by-name/bs/bs-manager/package.nix
+++ b/pkgs/by-name/bs/bs-manager/package.nix
@@ -97,7 +97,7 @@ buildNpmPackage (finalAttrs: {
     done
 
     mkdir -p $out/share/bs-manager
-    cp -r release/build/*-unpacked/{locales,resources{,.pak}} $out/share/bs-manager
+    cp -r release/build/*-unpacked/resources $out/share/bs-manager
 
     makeWrapper ${lib.getExe electron} $out/bin/bs-manager \
       --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
diff --git a/pkgs/by-name/ca/caprine/package.nix b/pkgs/by-name/ca/caprine/package.nix
index cd32fdc09816..babbf71191d1 100644
--- a/pkgs/by-name/ca/caprine/package.nix
+++ b/pkgs/by-name/ca/caprine/package.nix
@@ -46,7 +46,7 @@ buildNpmPackage rec {
 
     ${lib.optionalString stdenv.hostPlatform.isLinux ''
       mkdir -p $out/share/caprine
-      cp -r dist/*-unpacked/{locales,resources{,.pak}} $out/share/caprine
+      cp -r dist/*-unpacked/resources $out/share/caprine
 
       makeWrapper ${lib.getExe electron} $out/bin/caprine \
           --add-flags $out/share/caprine/resources/app.asar \
diff --git a/pkgs/by-name/ch/cheating-daddy/package.nix b/pkgs/by-name/ch/cheating-daddy/package.nix
index e9005d62b3e0..43cde9b49b42 100644
--- a/pkgs/by-name/ch/cheating-daddy/package.nix
+++ b/pkgs/by-name/ch/cheating-daddy/package.nix
@@ -84,7 +84,7 @@ buildNpmPackage (finalAttrs: {
     runHook preInstall
 
     mkdir -p $out/share/cheating-daddy
-    cp --recursive out/*/{locales,resources{,.pak}} $out/share/cheating-daddy
+    cp --recursive out/*/resources $out/share/cheating-daddy
     makeWrapper ${lib.getExe electron} $out/bin/cheating-daddy \
       --add-flags $out/share/cheating-daddy/resources/app.asar \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
diff --git a/pkgs/by-name/de/deltachat-desktop/package.nix b/pkgs/by-name/de/deltachat-desktop/package.nix
index 5da84dce5615..863741afba6d 100644
--- a/pkgs/by-name/de/deltachat-desktop/package.nix
+++ b/pkgs/by-name/de/deltachat-desktop/package.nix
@@ -111,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir -p $out/opt/DeltaChat
-    cp -r packages/target-electron/dist/*-unpacked/{locales,resources{,.pak}} $out/opt/DeltaChat
+    cp -r packages/target-electron/dist/*-unpacked/resources $out/opt/DeltaChat
 
     makeWrapper ${lib.getExe electron} $out/bin/${finalAttrs.meta.mainProgram} \
       --add-flags $out/opt/DeltaChat/resources/app.asar \
diff --git a/pkgs/by-name/do/dopamine/package.nix b/pkgs/by-name/do/dopamine/package.nix
index 1f1a8bbe5aa5..4bfdfdc62b1a 100644
--- a/pkgs/by-name/do/dopamine/package.nix
+++ b/pkgs/by-name/do/dopamine/package.nix
@@ -103,7 +103,7 @@ buildNpmPackage (finalAttrs: {
       else
         ''
           mkdir -p $out/share/dopamine
-          cp -r release/linux*unpacked/{locales,resources{,.pak}} $out/share/dopamine
+          cp -r release/*-unpacked/resources $out/share/dopamine
 
           makeWrapper ${lib.getExe electron} $out/bin/dopamine \
             --add-flags $out/share/dopamine/resources/app.asar \
diff --git a/pkgs/by-name/dr/drawio/package.nix b/pkgs/by-name/dr/drawio/package.nix
index af8b3c9e46c4..6eff46c8a9e8 100644
--- a/pkgs/by-name/dr/drawio/package.nix
+++ b/pkgs/by-name/dr/drawio/package.nix
@@ -94,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     mkdir -p "$out/share/lib/drawio"
-    cp -r dist/*-unpacked/{locales,resources{,.pak}} "$out/share/lib/drawio"
+    cp -r dist/*-unpacked/resources "$out/share/lib/drawio"
 
     install -Dm644 build/icon.svg "$out/share/icons/hicolor/scalable/apps/drawio.svg"
 
diff --git a/pkgs/by-name/fa/falkor/package.nix b/pkgs/by-name/fa/falkor/package.nix
index 900257712a8d..de921e129a7f 100644
--- a/pkgs/by-name/fa/falkor/package.nix
+++ b/pkgs/by-name/fa/falkor/package.nix
@@ -30,7 +30,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     mkdir -p $out/share/falkor
     substituteInPlace $out/share/applications/falkor.desktop \
       --replace-fail "/opt/Falkor/" ""
-    mv opt/Falkor/{resources,resources.pak,locales} $out/share/falkor
+    mv opt/Falkor/resources $out/share/falkor
 
     makeWrapper ${lib.getExe electron} $out/bin/falkor \
       --argv0 "falkor" \
diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
index 07763edfe439..ae7d0cd90cd9 100644
--- a/pkgs/by-name/fe/feishin/package.nix
+++ b/pkgs/by-name/fe/feishin/package.nix
@@ -94,10 +94,7 @@ buildNpmPackage (finalAttrs: {
   ''
   + lib.optionalString (stdenv.hostPlatform.isLinux && !webVersion) ''
     mkdir -p $out/share/feishin
-
-    pushd dist/*-unpacked/
-    cp -r locales resources{,.pak} $out/share/feishin
-    popd
+    cp -r dist/*-unpacked/resources $out/share/feishin
 
     # Code relies on checking app.isPackaged, which returns false if the executable is electron.
     # Set ELECTRON_FORCE_IS_PACKAGED=1.
diff --git a/pkgs/by-name/fi/filen-desktop/package.nix b/pkgs/by-name/fi/filen-desktop/package.nix
index 0632b917c0c5..e58c8aa9dfd9 100644
--- a/pkgs/by-name/fi/filen-desktop/package.nix
+++ b/pkgs/by-name/fi/filen-desktop/package.nix
@@ -172,7 +172,7 @@ buildNpmPackage {
         ''
           # Install the application resources.
           mkdir -p $out/share/${packageName}
-          cp -r prod/*-unpacked/{locales,resources{,.pak}} $out/share/${packageName}
+          cp -r prod/*-unpacked/resources $out/share/${packageName}
 
           # Install the desktop icon.
           mkdir -p $out/share/icons/hicolor/128x128/apps
diff --git a/pkgs/by-name/fo/folia-major/package.nix b/pkgs/by-name/fo/folia-major/package.nix
index 6b9e4888fb2f..d84f0d905e98 100644
--- a/pkgs/by-name/fo/folia-major/package.nix
+++ b/pkgs/by-name/fo/folia-major/package.nix
@@ -95,7 +95,7 @@ buildNpmPackage (finalAttrs: {
       else
         ''
           mkdir -p $out/share/folia-major
-          cp -r release/*-unpacked/{locales,resources{,.pak}} $out/share/folia-major/
+          cp -r release/*-unpacked/resources $out/share/folia-major/
 
           install -D build/icon.png $out/share/icons/hicolor/512x512/apps/folia-major.png
 
diff --git a/pkgs/by-name/fr/frama-c-gui/package.nix b/pkgs/by-name/fr/frama-c-gui/package.nix
index aa4e6032e316..43ff7468c9ac 100644
--- a/pkgs/by-name/fr/frama-c-gui/package.nix
+++ b/pkgs/by-name/fr/frama-c-gui/package.nix
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     mkdir -p "$out/share/lib/frama-c-gui"
-    cp -r dist/*-unpacked/{locales,resources{,.pak}} "$out/share/lib/frama-c-gui"
+    cp -r dist/*-unpacked/resources "$out/share/lib/frama-c-gui"
 
     install -Dm444 static/icon.png $out/share/icons/hicolor/512x512/apps/frama-c-gui.png
 
diff --git a/pkgs/by-name/fr/freetube/package.nix b/pkgs/by-name/fr/freetube/package.nix
index d107619ecfee..e8a268965a17 100644
--- a/pkgs/by-name/fr/freetube/package.nix
+++ b/pkgs/by-name/fr/freetube/package.nix
@@ -78,7 +78,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
     mkdir -p $out/share/freetube
-    cp -r build/*-unpacked/{locales,resources{,.pak}} -t $out/share/freetube
+    cp -r build/*-unpacked/resources -t $out/share/freetube
 
     makeWrapper ${lib.getExe electron} $out/bin/freetube \
       --add-flags "$out/share/freetube/resources/app.asar" \
diff --git a/pkgs/by-name/gi/gitify/package.nix b/pkgs/by-name/gi/gitify/package.nix
index e4dc25526cac..a419f7efba82 100644
--- a/pkgs/by-name/gi/gitify/package.nix
+++ b/pkgs/by-name/gi/gitify/package.nix
@@ -100,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
       else
         ''
           mkdir -p $out/share/gitify
-          cp -r dist/*-unpacked/{locales,resources{,.pak}} $out/share/gitify
+          cp -r dist/*-unpacked/resources $out/share/gitify
 
           mkdir -p $out/share/icons/hicolor/256x256/apps
           magick assets/images/app-icon.ico $out/share/icons/hicolor/256x256/apps/gitify.png
diff --git a/pkgs/by-name/go/goofcord/package.nix b/pkgs/by-name/go/goofcord/package.nix
index a6d506f7d53a..5a27c2ad871f 100644
--- a/pkgs/by-name/go/goofcord/package.nix
+++ b/pkgs/by-name/go/goofcord/package.nix
@@ -85,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir -p "$out/share/lib/goofcord"
-    cp -r ./dist/*-unpacked/{locales,resources{,.pak}} "$out/share/lib/goofcord"
+    cp -r ./dist/*-unpacked/resources "$out/share/lib/goofcord"
 
     install -Dm644 "assets/gf_icon.png" "$out/share/icons/hicolor/256x256/apps/goofcord.png"
 
diff --git a/pkgs/by-name/gr/gridtracker2/package.nix b/pkgs/by-name/gr/gridtracker2/package.nix
index 12f158f4194b..1d8f21e7c0d5 100644
--- a/pkgs/by-name/gr/gridtracker2/package.nix
+++ b/pkgs/by-name/gr/gridtracker2/package.nix
@@ -74,8 +74,6 @@ buildNpmPackage (finalAttrs: {
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     install -Dvm644 -t "$out/share/gridtracker2/resources" \
      ./dist/linux*/resources/*
-    install -Dvm644 -t "$out/share/gridtracker2/locales" \
-      ./dist/linux*/locales/*
     install -Dvm644 ./resources/icon.png \
       "$out/share/icons/hicolor/256x256/apps/gridtracker2.png"
 
diff --git a/pkgs/by-name/ht/httptoolkit/package.nix b/pkgs/by-name/ht/httptoolkit/package.nix
index b5e50f681ea5..453e55028c05 100644
--- a/pkgs/by-name/ht/httptoolkit/package.nix
+++ b/pkgs/by-name/ht/httptoolkit/package.nix
@@ -72,7 +72,7 @@ buildNpmPackage (finalAttrs: {
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     mkdir -p $out/share/httptoolkit
-    cp -r dist/*-unpacked/{locales,resources{,.pak}} $out/share/httptoolkit
+    cp -r dist/*-unpacked/resources $out/share/httptoolkit
 
     ln -s ${httptoolkit-server} $out/share/httptoolkit/resources/httptoolkit-server
 
diff --git a/pkgs/by-name/ip/iptvnator/package.nix b/pkgs/by-name/ip/iptvnator/package.nix
index 6ccc051e8c1b..7772d0db5b34 100644
--- a/pkgs/by-name/ip/iptvnator/package.nix
+++ b/pkgs/by-name/ip/iptvnator/package.nix
@@ -115,7 +115,7 @@ stdenv.mkDerivation (finalAttrs: {
       echo "ERROR: electron-builder output directory not found: $linuxDir" >&2
       exit 1
     fi
-    cp -r "$linuxDir"/{locales,resources{,.pak}} $out/share/iptvnator/
+    cp -r "$linuxDir"/resources $out/share/iptvnator/
 
     makeWrapper ${lib.getExe electron_43} $out/bin/iptvnator \
       --add-flags $out/share/iptvnator/resources/app.asar \
diff --git a/pkgs/by-name/iv/ivpn-ui/package.nix b/pkgs/by-name/iv/ivpn-ui/package.nix
index 07c12b3d8ef5..91fd0248868d 100644
--- a/pkgs/by-name/iv/ivpn-ui/package.nix
+++ b/pkgs/by-name/iv/ivpn-ui/package.nix
@@ -54,7 +54,7 @@ buildNpmPackage (finalAttrs: {
     runHook preInstall
 
     mkdir -p $out/share/ivpn-ui
-    cp -r dist/*-unpacked/{locales,resources{,.pak}} $out/share/ivpn-ui
+    cp -r dist/*-unpacked/resources $out/share/ivpn-ui
 
     install -Dm644 $src/ui/References/Linux/ui/ivpnicon.svg $out/share/icons/hicolor/scalable/apps/ivpn-ui.svg
 
diff --git a/pkgs/by-name/ji/jitsi-meet-electron/package.nix b/pkgs/by-name/ji/jitsi-meet-electron/package.nix
index 62fee935fc23..b724fc73f4f1 100644
--- a/pkgs/by-name/ji/jitsi-meet-electron/package.nix
+++ b/pkgs/by-name/ji/jitsi-meet-electron/package.nix
@@ -94,7 +94,7 @@ buildNpmPackage rec {
 
     ${lib.optionalString stdenv.hostPlatform.isLinux ''
       mkdir -p $out/share/jitsi-meet-electron
-      cp -r dist/*-unpacked/{locales,resources{,.pak}} $out/share/jitsi-meet-electron
+      cp -r dist/*-unpacked/resources $out/share/jitsi-meet-electron
 
       makeWrapper ${lib.getExe electron} $out/bin/jitsi-meet-electron \
           --add-flags $out/share/jitsi-meet-electron/resources/app.asar \
diff --git a/pkgs/by-name/ka/kando/package.nix b/pkgs/by-name/ka/kando/package.nix
index cc57d9f7a3c7..41a07e2ef8fa 100644
--- a/pkgs/by-name/ka/kando/package.nix
+++ b/pkgs/by-name/ka/kando/package.nix
@@ -103,7 +103,7 @@ buildNpmPackage (finalAttrs: {
 
     ${lib.optionalString stdenv.hostPlatform.isLinux ''
       mkdir -p $out/share/kando
-      cp -r out/*/{locales,resources{,.pak}} $out/share/kando
+      cp -r out/*/resources $out/share/kando
 
       install -Dm644 assets/icons/icon.svg $out/share/icons/hicolor/scalable/apps/kando.svg
 
diff --git a/pkgs/by-name/kn/knockoutcitylauncher/package.nix b/pkgs/by-name/kn/knockoutcitylauncher/package.nix
index c327634e2819..0547a7ae6b25 100644
--- a/pkgs/by-name/kn/knockoutcitylauncher/package.nix
+++ b/pkgs/by-name/kn/knockoutcitylauncher/package.nix
@@ -69,7 +69,7 @@ buildNpmPackage (finalAttrs: {
     rm -f "$out/share/knockoutcitylauncher/resources/default_app.asar"
 
     mkdir -p "$out/share/knockoutcitylauncher"
-    cp -r dist/*-unpacked/resources{,.pak} "$out/share/knockoutcitylauncher"
+    cp -r dist/*-unpacked/resources "$out/share/knockoutcitylauncher"
 
     makeWrapper ${lib.getExe electron} "$out/bin/knockoutcitylauncher" \
       --add-flag $out/share/knockoutcitylauncher/resources/app.asar \
diff --git a/pkgs/by-name/ko/koodo-reader/package.nix b/pkgs/by-name/ko/koodo-reader/package.nix
index 75319900ee1b..7705806a08e2 100644
--- a/pkgs/by-name/ko/koodo-reader/package.nix
+++ b/pkgs/by-name/ko/koodo-reader/package.nix
@@ -92,7 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
       install -Dm644 ${./mime-types.xml} $out/share/mime/packages/koodo-reader.xml
 
       mkdir -p $out/share/lib/koodo-reader
-      cp -r dist/*-unpacked/{locales,resources{,.pak}} $out/share/lib/koodo-reader
+      cp -r dist/*-unpacked/resources $out/share/lib/koodo-reader
     ''}
 
     ${lib.optionalString stdenv.hostPlatform.isDarwin ''
diff --git a/pkgs/by-name/ko/kopia-ui/package.nix b/pkgs/by-name/ko/kopia-ui/package.nix
index e32b5af7e61b..06df2cd0ce1f 100644
--- a/pkgs/by-name/ko/kopia-ui/package.nix
+++ b/pkgs/by-name/ko/kopia-ui/package.nix
@@ -57,7 +57,7 @@ buildNpmPackage {
   installPhase = ''
     runHook preInstall
     mkdir -p $out/share/kopia
-    cp -r ../dist/kopia-ui/*-unpacked/{locales,resources{,.pak}} $out/share/kopia
+    cp -r ../dist/kopia-ui/*-unpacked/resources $out/share/kopia
     install -Dm644 $src/icons/kopia.svg $out/share/icons/hicolor/scalable/apps/kopia.svg
     makeWrapper ${lib.getExe electron} $out/bin/kopia-ui \
       --prefix PATH : ${lib.makeBinPath [ kopia ]} \
diff --git a/pkgs/by-name/ku/kuro/package.nix b/pkgs/by-name/ku/kuro/package.nix
index 9e1d1f4ebf36..1e142fe96460 100644
--- a/pkgs/by-name/ku/kuro/package.nix
+++ b/pkgs/by-name/ku/kuro/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
 
     # resources
     mkdir -p "$out/share/lib/kuro"
-    cp -r ./dist/*-unpacked/{locales,resources{,.pak}} "$out/share/lib/kuro"
+    cp -r ./dist/*-unpacked/resources "$out/share/lib/kuro"
 
     # icons
     magick static/Icon.png -resize 512x512 kuro.png # original icon is 1024x1024, which isn't supported by hicolor
diff --git a/pkgs/by-name/le/legcord/package.nix b/pkgs/by-name/le/legcord/package.nix
index 801cd8babeb1..b59124cd2dbe 100644
--- a/pkgs/by-name/le/legcord/package.nix
+++ b/pkgs/by-name/le/legcord/package.nix
@@ -105,7 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir -p "$out/share/lib/legcord"
-    cp -r ./dist/*-unpacked/{locales,resources{,.pak}} "$out/share/lib/legcord"
+    cp -r ./dist/*-unpacked/resources "$out/share/lib/legcord"
 
     install -Dm644 "build/icon.png" "$out/share/icons/hicolor/256x256/apps/legcord.png"
 
diff --git a/pkgs/by-name/lo/logseq/package.nix b/pkgs/by-name/lo/logseq/package.nix
index 9eff3bf535ee..7358d72779b9 100644
--- a/pkgs/by-name/lo/logseq/package.nix
+++ b/pkgs/by-name/lo/logseq/package.nix
@@ -259,7 +259,7 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm644 static/icons/logseq.png "$out/share/icons/hicolor/512x512/apps/logseq.png"
 
     mkdir -p $out/share/logseq
-    cp -r static/out/*/{locales,resources{,.pak}} $out/share/logseq
+    cp -r static/out/*/resources $out/share/logseq
 
     makeWrapper ${lib.getExe electron} $out/bin/logseq \
         --add-flags $out/share/logseq/resources/app \
diff --git a/pkgs/by-name/lx/lx-music-desktop/package.nix b/pkgs/by-name/lx/lx-music-desktop/package.nix
index 83c6a3db021f..46f22cc51b44 100644
--- a/pkgs/by-name/lx/lx-music-desktop/package.nix
+++ b/pkgs/by-name/lx/lx-music-desktop/package.nix
@@ -102,7 +102,7 @@ buildNpmPackage (finalAttrs: {
     runHook preInstall
 
     mkdir -p "$out/opt/lx-music-desktop"
-    cp -r build/*-unpacked/{locales,resources{,.pak}} "$out/opt/lx-music-desktop"
+    cp -r build/*-unpacked/resources "$out/opt/lx-music-desktop"
     rm "$out/opt/lx-music-desktop/resources/app-update.yml"
 
     for size in 16 32 48 64 128 256 512; do
diff --git a/pkgs/by-name/ma/marktext/package.nix b/pkgs/by-name/ma/marktext/package.nix
index 38c566cafa79..168ad02ca378 100644
--- a/pkgs/by-name/ma/marktext/package.nix
+++ b/pkgs/by-name/ma/marktext/package.nix
@@ -113,7 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
       $out/share/applications/marktext.desktop
 
     # Copy the built app
-    cp -r dist/*-unpacked/{locales,resources{,.pak}} $out/lib/marktext
+    cp -r dist/*-unpacked/resources $out/lib/marktext
 
     pushd packages/desktop/build/icons/
     find -maxdepth 1 -mindepth 1 -type d -exec install -DT {}/marktext.png $out/share/icons/hicolor/{}/apps/marktext.png \;
diff --git a/pkgs/by-name/mq/mqtt-explorer/package.nix b/pkgs/by-name/mq/mqtt-explorer/package.nix
index 9bf6c15190d7..63456984316a 100644
--- a/pkgs/by-name/mq/mqtt-explorer/package.nix
+++ b/pkgs/by-name/mq/mqtt-explorer/package.nix
@@ -107,7 +107,7 @@ stdenv.mkDerivation rec {
     ${lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
       mkdir -p "$out/share/mqtt-explorer"/{app,icons/hicolor}
 
-      cp -r build/*-unpacked/{locales,resources{,.pak}} "$out/share/mqtt-explorer/app"
+      cp -r build/*-unpacked/resources "$out/share/mqtt-explorer/app"
 
       for file in res/appx/Square44x44Logo.targetsize-*_altform-unplated.png; do
 
diff --git a/pkgs/by-name/mu/mullvad-vpn/package.nix b/pkgs/by-name/mu/mullvad-vpn/package.nix
index 8b8c919425b9..e2b075930be0 100644
--- a/pkgs/by-name/mu/mullvad-vpn/package.nix
+++ b/pkgs/by-name/mu/mullvad-vpn/package.nix
@@ -69,7 +69,7 @@ buildNpmPackage (finalAttrs: {
     runHook preInstall
 
     mkdir -p $out/share/mullvad-vpn/
-    cp -r ../dist/*-unpacked/{locales,resources{,.pak}} $out/share/mullvad-vpn/
+    cp -r ../dist/*-unpacked/resources $out/share/mullvad-vpn/
     cp ../graphics/icon{-square,}.svg $out/share/mullvad-vpn/resources/
 
     install -D ../graphics/icon.svg $out/share/icons/hicolor/scalable/apps/mullvad-vpn.svg
diff --git a/pkgs/by-name/ne/netron/package.nix b/pkgs/by-name/ne/netron/package.nix
index eaab9ed0c8ea..fa9147d7d345 100644
--- a/pkgs/by-name/ne/netron/package.nix
+++ b/pkgs/by-name/ne/netron/package.nix
@@ -54,12 +54,8 @@ buildNpmPackage (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir $out
-
-    pushd dist/linux-${lib.optionalString stdenv.hostPlatform.isAarch64 "arm64-"}unpacked
     mkdir -p $out/opt/netron
-    cp -r locales resources{,.pak} $out/opt/netron
-    popd
+    cp -r dist/*-unpacked/resources $out/opt/netron
 
     makeWrapper '${lib.getExe electron}' "$out/bin/netron" \
       --add-flags $out/opt/netron/resources/app.asar \
diff --git a/pkgs/by-name/op/openscreen/package.nix b/pkgs/by-name/op/openscreen/package.nix
index 00d900702312..1d7316a99336 100644
--- a/pkgs/by-name/op/openscreen/package.nix
+++ b/pkgs/by-name/op/openscreen/package.nix
@@ -77,7 +77,7 @@ buildNpmPackage (finalAttrs: {
 
     ${lib.optionalString stdenv.hostPlatform.isLinux ''
       mkdir -p $out/share/openscreen
-      cp -r release/*/*-unpacked/{locales,resources{,.pak}} $out/share/openscreen
+      cp -r release/*/*-unpacked/resources $out/share/openscreen
 
       makeWrapper ${lib.getExe electron} $out/bin/openscreen \
           --add-flags $out/share/openscreen/resources/app.asar \
diff --git a/pkgs/by-name/pe/pear-desktop/package.nix b/pkgs/by-name/pe/pear-desktop/package.nix
index e011c3e4a230..45bc7348fb1c 100644
--- a/pkgs/by-name/pe/pear-desktop/package.nix
+++ b/pkgs/by-name/pe/pear-desktop/package.nix
@@ -83,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     mkdir -p "$out/share/pear-desktop"
-    cp -r pack/*-unpacked/{locales,resources{,.pak}} "$out/share/pear-desktop"
+    cp -r pack/*-unpacked/resources "$out/share/pear-desktop"
 
     pushd assets/generated/icons/png
     for file in *.png; do
diff --git a/pkgs/by-name/pe/penpot-desktop/package.nix b/pkgs/by-name/pe/penpot-desktop/package.nix
index 0c88f18200f2..4c174cb8a992 100644
--- a/pkgs/by-name/pe/penpot-desktop/package.nix
+++ b/pkgs/by-name/pe/penpot-desktop/package.nix
@@ -63,12 +63,8 @@ buildNpmPackage rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir $out
-
-    pushd dist/linux-${lib.optionalString stdenv.hostPlatform.isAarch64 "arm64-"}unpacked
     mkdir -p $out/opt/Penpot
-    cp -r locales resources{,.pak} $out/opt/Penpot
-    popd
+    cp -r dist/*-unpacked/resources $out/opt/Penpot
 
     makeWrapper '${lib.getExe electron}' "$out/bin/penpot-desktop" \
       --add-flags $out/opt/Penpot/resources/app.asar \
diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
index 11432d1c8e9a..e26c65cbc72f 100644
--- a/pkgs/by-name/po/podman-desktop/package.nix
+++ b/pkgs/by-name/po/podman-desktop/package.nix
@@ -143,7 +143,7 @@ stdenv.mkDerivation (finalAttrs: {
       ''
       + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
         mkdir -p "$out/share/lib/podman-desktop"
-        cp -r dist/*-unpacked/{locales,resources{,.pak}} "$out/share/lib/podman-desktop"
+        cp -r dist/*-unpacked/resources "$out/share/lib/podman-desktop"
 
         install -Dm644 buildResources/icon.svg "$out/share/icons/hicolor/scalable/apps/podman-desktop.svg"
 
diff --git a/pkgs/by-name/re/recordly/package.nix b/pkgs/by-name/re/recordly/package.nix
index 2d5854f66939..4cc99dd96fa0 100644
--- a/pkgs/by-name/re/recordly/package.nix
+++ b/pkgs/by-name/re/recordly/package.nix
@@ -72,7 +72,7 @@ buildNpmPackage (finalAttrs: {
     runHook preInstall
 
     mkdir -p $out/share/recordly
-    cp -r release/linux*-unpacked/{locales,resources{,.pak}} $out/share/recordly
+    cp -r release/linux*-unpacked/resources $out/share/recordly
 
     makeWrapper ${lib.getExe electron} $out/bin/recordly \
       --add-flags $out/share/recordly/resources/app.asar \
diff --git a/pkgs/by-name/re/redisinsight/package.nix b/pkgs/by-name/re/redisinsight/package.nix
index 106dd7f82a5a..488a2adc97f6 100644
--- a/pkgs/by-name/re/redisinsight/package.nix
+++ b/pkgs/by-name/re/redisinsight/package.nix
@@ -141,7 +141,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p "$out/share/redisinsight"/{app,defaults,static/plugins,static/resources/plugins}
 
-    cp -r release/*-unpacked/{locales,resources{,.pak}} "$out/share/redisinsight/app"
+    cp -r release/*-unpacked/resources "$out/share/redisinsight/app"
     mv "$out/share/redisinsight/app/resources/resources" "$out/share/redisinsight"
 
     # icons
diff --git a/pkgs/by-name/ri/ride/package.nix b/pkgs/by-name/ri/ride/package.nix
index c6299c576a24..fa25d1597c9f 100644
--- a/pkgs/by-name/ri/ride/package.nix
+++ b/pkgs/by-name/ri/ride/package.nix
@@ -101,7 +101,7 @@ buildNpmPackage rec {
       install -Dm644 $src/D.svg $out/share/icons/hicolor/scalable/apps/ride.svg
 
       mkdir -p $out/share/ride
-      cp -r locales resources{,.pak} $out/share/ride
+      cp -r resources $out/share/ride
       makeShellWrapper ${lib.getExe electron} $out/bin/ride \
           --add-flags $out/share/ride/resources/app.asar \
           --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
diff --git a/pkgs/by-name/rs/rstudio/package.nix b/pkgs/by-name/rs/rstudio/package.nix
index 27d7cb9e3c78..85bb5ec6fbac 100644
--- a/pkgs/by-name/rs/rstudio/package.nix
+++ b/pkgs/by-name/rs/rstudio/package.nix
@@ -359,7 +359,7 @@ stdenv.mkDerivation (finalAttrs: {
   + lib.optionalString (!server && stdenv.hostPlatform.isLinux) ''
     # remove unneeded electron files, since we'll wrap the app with our own electron
     shopt -s extglob
-    rm -r $out/lib/rstudio/!(locales|resources|resources.pak)
+    rm -r $out/lib/rstudio/!(resources)
 
     makeWrapper ${lib.getExe electron} "$out/bin/rstudio" \
       --add-flags "$out/lib/rstudio/resources/app/" \
diff --git a/pkgs/by-name/sh/shiru/package.nix b/pkgs/by-name/sh/shiru/package.nix
index 4c786b5fa336..4867e1e8d642 100644
--- a/pkgs/by-name/sh/shiru/package.nix
+++ b/pkgs/by-name/sh/shiru/package.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     mkdir -p "$out/share/lib/shiru"
-    cp -r dist/*-unpacked/{locales,resources{,.pak}} "$out/share/lib/shiru"
+    cp -r dist/*-unpacked/resources "$out/share/lib/shiru"
 
     install -Dm644 buildResources/icon.png "$out/share/icons/hicolor/512x512/apps/shiru.png"
 
diff --git a/pkgs/by-name/sh/shogihome/package.nix b/pkgs/by-name/sh/shogihome/package.nix
index a8bd8d142525..ca1fb6215f53 100644
--- a/pkgs/by-name/sh/shogihome/package.nix
+++ b/pkgs/by-name/sh/shogihome/package.nix
@@ -95,7 +95,7 @@ buildNpmPackage (finalAttrs: {
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     mkdir -p "$out/share/lib/shogihome"
-    cp -r dist/*-unpacked/{locales,resources{,.pak}} "$out/share/lib/shogihome"
+    cp -r dist/*-unpacked/resources "$out/share/lib/shogihome"
 
     install -Dm444 'docs/icon.svg' "$out/share/icons/hicolor/scalable/apps/shogihome.svg"
 
diff --git a/pkgs/by-name/si/siyuan/package.nix b/pkgs/by-name/si/siyuan/package.nix
index 908d878dd956..3363cc2828f3 100644
--- a/pkgs/by-name/si/siyuan/package.nix
+++ b/pkgs/by-name/si/siyuan/package.nix
@@ -181,7 +181,7 @@ stdenv.mkDerivation (finalAttrs: {
   + lib.optionalString isLinux ''
     mkdir -p $out/share/siyuan
 
-    cp -r build/*-unpacked/{locales,resources{,.pak}} $out/share/siyuan
+    cp -r build/*-unpacked/resources $out/share/siyuan
 
     makeWrapper ${lib.getExe electron} $out/bin/siyuan \
         --chdir $out/share/siyuan/resources \
diff --git a/pkgs/by-name/sl/slimevr/package.nix b/pkgs/by-name/sl/slimevr/package.nix
index 62bc41a1e859..3cec1ed11773 100644
--- a/pkgs/by-name/sl/slimevr/package.nix
+++ b/pkgs/by-name/sl/slimevr/package.nix
@@ -86,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir -p $out/share/slimevr
-    cp -r gui/dist/artifacts/*/*-unpacked/{locales,resources{,.pak}} $out/share/slimevr/
+    cp -r gui/dist/artifacts/*/*-unpacked/resources $out/share/slimevr/
     # `JAVA_HOME`, `JAVA_TOOL_OPTIONS`, and `--path` are so the GUI can
     # launch the server.
     makeWrapper ${lib.getExe electron} $out/bin/slimevr \
diff --git a/pkgs/by-name/sp/sparkle/package.nix b/pkgs/by-name/sp/sparkle/package.nix
index 339b7a4a667a..97277248c224 100644
--- a/pkgs/by-name/sp/sparkle/package.nix
+++ b/pkgs/by-name/sp/sparkle/package.nix
@@ -114,7 +114,7 @@ buildNpmPackage (finalAttrs: {
         ''
           mkdir -p $out/share/sparkle
           install -D resources/icon.png $out/share/icons/hicolor/512x512/apps/sparkle.png
-          cp -r dist/*-unpacked/{locales,resources{,.pak}} $out/share/sparkle/
+          cp -r dist/*-unpacked/resources $out/share/sparkle/
           makeWrapper ${lib.getExe electron} $out/bin/sparkle \
             --add-flags $out/share/sparkle/resources/app.asar \
             --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
diff --git a/pkgs/by-name/sp/splayer-next/package.nix b/pkgs/by-name/sp/splayer-next/package.nix
index 5bae081e2aa6..5cece264354e 100644
--- a/pkgs/by-name/sp/splayer-next/package.nix
+++ b/pkgs/by-name/sp/splayer-next/package.nix
@@ -148,10 +148,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     # remove references to nodejs
-    find dist/*-unpacked/{locales,resources{,.pak}} -type f -exec remove-references-to -t ${nodejs} '{}' \;
+    find dist/*-unpacked/resources -type f -exec remove-references-to -t ${nodejs} '{}' \;
 
     mkdir -p "${shareDir}"
-    cp -Pr --no-preserve=ownership dist/*-unpacked/{locales,resources{,.pak}} "${shareDir}"
+    cp -Pr --no-preserve=ownership dist/*-unpacked/resources "${shareDir}"
 
     _icon_sizes=(16x16 32x32 96x96 192x192 256x256 512x512)
     for _icons in "''${_icon_sizes[@]}";do
diff --git a/pkgs/by-name/st/stoat-desktop/package.nix b/pkgs/by-name/st/stoat-desktop/package.nix
index 8127ced50379..3b9923368613 100644
--- a/pkgs/by-name/st/stoat-desktop/package.nix
+++ b/pkgs/by-name/st/stoat-desktop/package.nix
@@ -131,7 +131,7 @@ stdenv.mkDerivation (finalAttrs: {
       find out/*/resources/app/node_modules -type f -executable -exec remove-references-to -t ${nodejs} '{}' \;
 
       mkdir -p "$out/share/stoat-desktop"
-      cp -r out/*/resources{,.pak} "$out/share/stoat-desktop"
+      cp -r out/*/resources "$out/share/stoat-desktop"
 
       makeWrapper ${lib.getExe electron} "$out/bin/stoat-desktop" \
         --add-flag $out/share/stoat-desktop/resources/app.asar \
diff --git a/pkgs/by-name/un/unofficial-homestuck-collection/package.nix b/pkgs/by-name/un/unofficial-homestuck-collection/package.nix
index e3df2eb7eb49..6e51d360e559 100644
--- a/pkgs/by-name/un/unofficial-homestuck-collection/package.nix
+++ b/pkgs/by-name/un/unofficial-homestuck-collection/package.nix
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm644 build/dev.bambosh.UnofficialHomestuckCollection.metainfo.xml $out/share/metainfo/dev.bambosh.UnofficialHomestuckCollection.metainfo.xml
     install -Dm644 build/dev.bambosh.UnofficialHomestuckCollection.desktop $out/share/applications/dev.bambosh.UnofficialHomestuckCollection.desktop
     install  -d $out/bin $out/share/unofficial-homestuck-collection
-    cp -r dist_electron/*-unpacked/{locales,resources{,.pak}} $out/share/unofficial-homestuck-collection
+    cp -r dist_electron/*-unpacked/resources $out/share/unofficial-homestuck-collection
     makeWrapper ${lib.getExe electron} $out/bin/unofficial-homestuck-collection \
       --add-flags $out/share/unofficial-homestuck-collection/resources/app.asar \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
diff --git a/pkgs/by-name/va/vacuum-tube/package.nix b/pkgs/by-name/va/vacuum-tube/package.nix
index dc6b74df3c2c..78a29d6b7a18 100644
--- a/pkgs/by-name/va/vacuum-tube/package.nix
+++ b/pkgs/by-name/va/vacuum-tube/package.nix
@@ -44,8 +44,8 @@ buildNpmPackage rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/opt
-    cp -r ./dist/*-unpacked $out/opt/VacuumTube
+    mkdir -p $out/opt/VacuumTube
+    cp -r ./dist/*-unpacked/resources $out/opt/VacuumTube
 
     for i in 16 32 48 64 256 512; do
       install -Dm644 "assets/icons/$i"x"$i.png" \
diff --git a/pkgs/by-name/vi/vikunja/desktop.nix b/pkgs/by-name/vi/vikunja/desktop.nix
index e010c64ddc5a..65c820ef72a5 100644
--- a/pkgs/by-name/vi/vikunja/desktop.nix
+++ b/pkgs/by-name/vi/vikunja/desktop.nix
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     ${lib.optionalString stdenv.hostPlatform.isLinux ''
       mkdir -p "$out/share/lib/vikunja-desktop"
-      cp -r ./dist/*-unpacked/{locales,resources{,.pak}} "$out/share/lib/vikunja-desktop"
+      cp -r ./dist/*-unpacked/resources "$out/share/lib/vikunja-desktop"
       cp -r ./node_modules "$out/share/lib/vikunja-desktop/resources"
 
       install -Dm644 "build/icon.png" "$out/share/icons/hicolor/256x256/apps/vikunja-desktop.png"
diff --git a/pkgs/by-name/vo/voicevox/package.nix b/pkgs/by-name/vo/voicevox/package.nix
index d7c8ff60d7aa..a0359459e3a7 100644
--- a/pkgs/by-name/vo/voicevox/package.nix
+++ b/pkgs/by-name/vo/voicevox/package.nix
@@ -117,7 +117,7 @@ stdenv.mkDerivation (finalAttrs: {
       install -Dm644 public/icon.png $out/share/icons/hicolor/256x256/apps/voicevox.png
 
       mkdir -p $out/share/voicevox
-      cp -r dist_electron/*-unpacked/{locales,resources{,.pak}} $out/share/voicevox
+      cp -r dist_electron/*-unpacked/resources $out/share/voicevox
 
       makeWrapper ${lib.getExe electron} $out/bin/voicevox \
         --add-flags $out/share/voicevox/resources/app.asar \
diff --git a/pkgs/by-name/wh/whatsapp-electron/package.nix b/pkgs/by-name/wh/whatsapp-electron/package.nix
index da83a2083ca9..0ff7087f1990 100644
--- a/pkgs/by-name/wh/whatsapp-electron/package.nix
+++ b/pkgs/by-name/wh/whatsapp-electron/package.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
     mkdir -p "$out/share/whatsapp-electron"
-    cp -r dist/*-unpacked/{locales,resources{,.pak}} "$out/share/whatsapp-electron"
+    cp -r dist/*-unpacked/resources "$out/share/whatsapp-electron"
 
     install -D assets/whatsapp-icon-512x512.png $out/share/icons/hicolor/512x512/apps/whatsapp.png
     install -D assets/whatsapp-icon-512x512.svg $out/share/icons/hicolor/scalable/apps/whatsapp.svg
diff --git a/pkgs/by-name/wi/wire-desktop/package.nix b/pkgs/by-name/wi/wire-desktop/package.nix
index 511885c6f825..87576d4f16ce 100644
--- a/pkgs/by-name/wi/wire-desktop/package.nix
+++ b/pkgs/by-name/wi/wire-desktop/package.nix
@@ -139,7 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
   + lib.optionalString (stdenv.hostPlatform.isLinux) ''
 
     mkdir -p $out/share/wire-desktop
-    cp -r wrap/dist/linux-unpacked/{locales,resources{,.pak}} $out/share/wire-desktop
+    cp -r wrap/dist/*-unpacked/resources $out/share/wire-desktop
 
     makeWrapper ${lib.getExe electron} $out/bin/wire-desktop \
       --add-flags $out/share/wire-desktop/resources/app.asar \
diff --git a/pkgs/by-name/yt/ytmdesktop/package.nix b/pkgs/by-name/yt/ytmdesktop/package.nix
index f6cd1f87a431..e7ad90ae00f2 100644
--- a/pkgs/by-name/yt/ytmdesktop/package.nix
+++ b/pkgs/by-name/yt/ytmdesktop/package.nix
@@ -117,7 +117,7 @@ stdenv.mkDerivation (finalAttrs: {
   + lib.optionalString stdenv.hostPlatform.isLinux ''
 
     mkdir -p "$out"/share/ytmdesktop
-    cp -r out/*/{locales,resources{,.pak}} "$out"/share/ytmdesktop
+    cp -r out/*/resources "$out"/share/ytmdesktop
 
     install -Dm644 src/assets/icons/ytmd.png "$out"/share/pixmaps/ytmdesktop.png
 
diff --git a/pkgs/tools/security/bitwarden-directory-connector/default.nix b/pkgs/tools/security/bitwarden-directory-connector/default.nix
index e45235fbd5cd..4bf68a62d5c9 100644
--- a/pkgs/tools/security/bitwarden-directory-connector/default.nix
+++ b/pkgs/tools/security/bitwarden-directory-connector/default.nix
@@ -106,7 +106,7 @@ in
         -c.npmRebuild=false
 
       mkdir -p $out/share/bitwarden-directory-connector $out/bin
-      cp -r dist/*-unpacked/{locales,resources{,.pak}} $out/share/bitwarden-directory-connector
+      cp -r dist/*-unpacked/resources $out/share/bitwarden-directory-connector
 
       makeWrapper ${lib.getExe electron} $out/bin/bitwarden-directory-connector \
         --add-flags $out/share/bitwarden-directory-connector/resources/app.asar \
