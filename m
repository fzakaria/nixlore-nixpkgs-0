From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] teamviewer: migrate to by-name
Date: Tue, 31 Mar 2026 21:59:47 +0000
Message-ID: <505476.patch.3a83af709f7f@nixpkgs.nixlore.dev>
In-Reply-To: <505476@nixpkgs.nixlore.dev>
References: <505476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505476/commits/3a83af709f7fd4493df000974895f0ea07829c0d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/remote/teamviewer/default.nix  | 167 ------------------
 .../remote/teamviewer/update-teamviewer.sh    |  23 ---
 pkgs/by-name/te/teamviewer/package.nix        | 167 ++++++++++++++++++
 .../te/teamviewer/update-teamviewer.sh        |  23 +++
 pkgs/top-level/all-packages.nix               |   2 -
 5 files changed, 190 insertions(+), 192 deletions(-)
 delete mode 100644 pkgs/applications/networking/remote/teamviewer/default.nix
 delete mode 100755 pkgs/applications/networking/remote/teamviewer/update-teamviewer.sh
 create mode 100644 pkgs/by-name/te/teamviewer/package.nix
 create mode 100755 pkgs/by-name/te/teamviewer/update-teamviewer.sh

diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
deleted file mode 100644
index b6218e40fa42..000000000000
--- a/pkgs/applications/networking/remote/teamviewer/default.nix
+++ /dev/null
@@ -1,167 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoPatchelfHook,
-  makeWrapper,
-  xdg-utils,
-  dbus,
-  getconf,
-  glibc,
-  libxrandr,
-  libx11,
-  libxext,
-  libxdamage,
-  libxtst,
-  libsm,
-  libxfixes,
-  coreutils,
-  wrapQtAppsHook,
-  icu63,
-  nss,
-  minizip,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "teamviewer";
-  # teamviewer itself has not development files but the dev output removes propagated other dev outputs from runtime
-  outputs = [
-    "out"
-    "dev"
-  ];
-  version = "15.74.3";
-
-  src =
-    let
-      base_url = "https://dl.teamviewer.com/download/linux/version_${lib.versions.major version}x";
-    in
-    {
-      x86_64-linux = fetchurl {
-        url = "${base_url}/teamviewer_${version}_amd64.deb";
-        hash = "sha256-7QQlGzIr3BBFaur8ycGY0VuYz21cJI+EfCsRuCAr8XA=";
-      };
-      aarch64-linux = fetchurl {
-        url = "${base_url}/teamviewer_${version}_arm64.deb";
-        hash = "sha256-prz3RaeMykgLrK9ai3/ivzRsUFT1dyWP1xymEl3s4eA=";
-      };
-    }
-    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-
-  unpackPhase = ''
-    ar x $src
-    tar xf data.tar.*
-  '';
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    makeWrapper
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    minizip
-    icu63
-    nss
-  ];
-
-  installPhase = ''
-    mkdir -p $out/share/teamviewer $out/bin $out/share/applications
-    cp -a opt/teamviewer/* $out/share/teamviewer
-    rm -R \
-      $out/share/teamviewer/logfiles \
-      $out/share/teamviewer/config \
-      $out/share/teamviewer/tv_bin/script/{teamviewer_setup,teamviewerd.sysv,teamviewerd.service,teamviewerd.*.conf,tv-delayed-start.sh}
-
-    # Teamviewer packages its own qt library files. So do not use nixpkgs qt files. These will cause issues
-    # See https://github.com/NixOS/nixpkgs/issues/321333
-
-    ln -s $out/share/teamviewer/tv_bin/script/teamviewer $out/bin
-    ln -s $out/share/teamviewer/tv_bin/teamviewerd $out/bin
-    ln -s $out/share/teamviewer/tv_bin/desktop/com.teamviewer.*.desktop $out/share/applications
-    ln -s /var/lib/teamviewer $out/share/teamviewer/config
-    ln -s /var/log/teamviewer $out/share/teamviewer/logfiles
-    ln -s ${xdg-utils}/bin $out/share/teamviewer/tv_bin/xdg-utils
-
-    declare in_script_dir="./opt/teamviewer/tv_bin/script"
-
-    install -d "$out/share/dbus-1/services"
-    install -m 644 "$in_script_dir/com.teamviewer.TeamViewer.service" "$out/share/dbus-1/services"
-    substituteInPlace "$out/share/dbus-1/services/com.teamviewer.TeamViewer.service" \
-      --replace-fail '/opt/teamviewer/tv_bin/TeamViewer' \
-        "$out/share/teamviewer/tv_bin/TeamViewer"
-    install -m 644 "$in_script_dir/com.teamviewer.TeamViewer.Desktop.service" "$out/share/dbus-1/services"
-    substituteInPlace "$out/share/dbus-1/services/com.teamviewer.TeamViewer.Desktop.service" \
-      --replace-fail '/opt/teamviewer/tv_bin/TeamViewer_Desktop' \
-        "$out/share/teamviewer/tv_bin/TeamViewer_Desktop"
-
-    install -d "$out/share/dbus-1/system.d"
-    install -m 644 "$in_script_dir/com.teamviewer.TeamViewer.Daemon.conf" "$out/share/dbus-1/system.d"
-
-    install -d "$out/share/polkit-1/actions"
-    install -m 644 "$in_script_dir/com.teamviewer.TeamViewer.policy" "$out/share/polkit-1/actions"
-    substituteInPlace "$out/share/polkit-1/actions/com.teamviewer.TeamViewer.policy" \
-      --replace '/opt/teamviewer/tv_bin/script/execscript' \
-        "$out/share/teamviewer/tv_bin/script/execscript"
-
-    mkdir -p $out/share/icons/hicolor/scalable/apps
-    ln -s $out/share/teamviewer/tv_bin/desktop/TeamViewer.svg $out/share/icons/hicolor/scalable/apps/TeamViewer.svg
-
-    sed -i "s,/opt/teamviewer,$out/share/teamviewer,g" $out/share/teamviewer/tv_bin/desktop/com.teamviewer.*.desktop
-
-    substituteInPlace $out/share/teamviewer/tv_bin/script/tvw_aux \
-      --replace '/lib64/ld-linux-x86-64.so.2' '${glibc.out}/lib/ld-linux-x86-64.so.2'
-    substituteInPlace $out/share/teamviewer/tv_bin/script/tvw_config \
-      --replace '/var/run/' '/run/'
-  '';
-
-  makeWrapperArgs = [
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        getconf
-        coreutils
-      ]
-    }"
-    "--prefix LD_LIBRARY_PATH : ${
-      lib.makeLibraryPath [
-        libxrandr
-        libx11
-        libxext
-        libxdamage
-        libxtst
-        libsm
-        libxfixes
-        dbus
-        icu63
-      ]
-    }"
-  ];
-
-  postFixup = ''
-    wrapProgram $out/share/teamviewer/tv_bin/teamviewerd ''${makeWrapperArgs[@]}
-    # tv_bin/script/teamviewer runs tvw_main which runs tv_bin/TeamViewer
-    wrapProgram $out/share/teamviewer/tv_bin/script/teamviewer ''${makeWrapperArgs[@]} ''${qtWrapperArgs[@]}
-    wrapProgram $out/share/teamviewer/tv_bin/teamviewer-config ''${makeWrapperArgs[@]} ''${qtWrapperArgs[@]}
-    wrapProgram $out/share/teamviewer/tv_bin/TeamViewer_Desktop ''${makeWrapperArgs[@]} ''${qtWrapperArgs[@]}
-  '';
-
-  dontStrip = true;
-  dontWrapQtApps = true;
-  preferLocalBuild = true;
-
-  passthru.updateScript = ./update-teamviewer.sh;
-
-  meta = {
-    homepage = "https://www.teamviewer.com";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    description = "Desktop sharing application, providing remote support and online meetings";
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
-    maintainers = with lib.maintainers; [
-      jraygauthier
-      gador
-      c4patino
-    ];
-  };
-}
diff --git a/pkgs/applications/networking/remote/teamviewer/update-teamviewer.sh b/pkgs/applications/networking/remote/teamviewer/update-teamviewer.sh
deleted file mode 100755
index 732a44a30b7f..000000000000
--- a/pkgs/applications/networking/remote/teamviewer/update-teamviewer.sh
+++ /dev/null
@@ -1,23 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bash curl gnugrep jq nix nix-prefetch nix-prefetch-scripts common-updater-scripts
-
-set -euo pipefail
-
-current_version=$(nix eval --raw -f . teamviewer.version)
-latest_version=$(curl -s https://www.teamviewer.com/en-us/download/portal/linux/ | grep -oP 'Current version: <span data-dl-version-label>\K[0-9]+\.[0-9]+\.[0-9]+')
-
-echo "current version: $current_version"
-echo "latest version:  $latest_version"
-
-if [[ "$latest_version" == "$current_version" ]]; then
-  echo "package is up-to-date"
-  exit 0
-fi
-
-update-source-version teamviewer "$latest_version"
-
-systems=$(nix eval --json -f . teamviewer.meta.platforms | jq --raw-output '.[]')
-for system in $systems; do
-  hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url $(nix eval --raw -f . teamviewer.src.url --system "$system")))
-  update-source-version teamviewer $latest_version $hash --system=$system --ignore-same-version --ignore-same-hash
-done
diff --git a/pkgs/by-name/te/teamviewer/package.nix b/pkgs/by-name/te/teamviewer/package.nix
new file mode 100644
index 000000000000..bae0059e6268
--- /dev/null
+++ b/pkgs/by-name/te/teamviewer/package.nix
@@ -0,0 +1,167 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  makeWrapper,
+  xdg-utils,
+  dbus,
+  getconf,
+  glibc,
+  libxrandr,
+  libx11,
+  libxext,
+  libxdamage,
+  libxtst,
+  libsm,
+  libxfixes,
+  coreutils,
+  libsForQt5,
+  icu63,
+  nss,
+  minizip,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "teamviewer";
+  # teamviewer itself has not development files but the dev output removes propagated other dev outputs from runtime
+  outputs = [
+    "out"
+    "dev"
+  ];
+  version = "15.74.3";
+
+  src =
+    let
+      base_url = "https://dl.teamviewer.com/download/linux/version_${lib.versions.major version}x";
+    in
+    {
+      x86_64-linux = fetchurl {
+        url = "${base_url}/teamviewer_${version}_amd64.deb";
+        hash = "sha256-7QQlGzIr3BBFaur8ycGY0VuYz21cJI+EfCsRuCAr8XA=";
+      };
+      aarch64-linux = fetchurl {
+        url = "${base_url}/teamviewer_${version}_arm64.deb";
+        hash = "sha256-prz3RaeMykgLrK9ai3/ivzRsUFT1dyWP1xymEl3s4eA=";
+      };
+    }
+    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  unpackPhase = ''
+    ar x $src
+    tar xf data.tar.*
+  '';
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeWrapper
+    libsForQt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    minizip
+    icu63
+    nss
+  ];
+
+  installPhase = ''
+    mkdir -p $out/share/teamviewer $out/bin $out/share/applications
+    cp -a opt/teamviewer/* $out/share/teamviewer
+    rm -R \
+      $out/share/teamviewer/logfiles \
+      $out/share/teamviewer/config \
+      $out/share/teamviewer/tv_bin/script/{teamviewer_setup,teamviewerd.sysv,teamviewerd.service,teamviewerd.*.conf,tv-delayed-start.sh}
+
+    # Teamviewer packages its own qt library files. So do not use nixpkgs qt files. These will cause issues
+    # See https://github.com/NixOS/nixpkgs/issues/321333
+
+    ln -s $out/share/teamviewer/tv_bin/script/teamviewer $out/bin
+    ln -s $out/share/teamviewer/tv_bin/teamviewerd $out/bin
+    ln -s $out/share/teamviewer/tv_bin/desktop/com.teamviewer.*.desktop $out/share/applications
+    ln -s /var/lib/teamviewer $out/share/teamviewer/config
+    ln -s /var/log/teamviewer $out/share/teamviewer/logfiles
+    ln -s ${xdg-utils}/bin $out/share/teamviewer/tv_bin/xdg-utils
+
+    declare in_script_dir="./opt/teamviewer/tv_bin/script"
+
+    install -d "$out/share/dbus-1/services"
+    install -m 644 "$in_script_dir/com.teamviewer.TeamViewer.service" "$out/share/dbus-1/services"
+    substituteInPlace "$out/share/dbus-1/services/com.teamviewer.TeamViewer.service" \
+      --replace-fail '/opt/teamviewer/tv_bin/TeamViewer' \
+        "$out/share/teamviewer/tv_bin/TeamViewer"
+    install -m 644 "$in_script_dir/com.teamviewer.TeamViewer.Desktop.service" "$out/share/dbus-1/services"
+    substituteInPlace "$out/share/dbus-1/services/com.teamviewer.TeamViewer.Desktop.service" \
+      --replace-fail '/opt/teamviewer/tv_bin/TeamViewer_Desktop' \
+        "$out/share/teamviewer/tv_bin/TeamViewer_Desktop"
+
+    install -d "$out/share/dbus-1/system.d"
+    install -m 644 "$in_script_dir/com.teamviewer.TeamViewer.Daemon.conf" "$out/share/dbus-1/system.d"
+
+    install -d "$out/share/polkit-1/actions"
+    install -m 644 "$in_script_dir/com.teamviewer.TeamViewer.policy" "$out/share/polkit-1/actions"
+    substituteInPlace "$out/share/polkit-1/actions/com.teamviewer.TeamViewer.policy" \
+      --replace '/opt/teamviewer/tv_bin/script/execscript' \
+        "$out/share/teamviewer/tv_bin/script/execscript"
+
+    mkdir -p $out/share/icons/hicolor/scalable/apps
+    ln -s $out/share/teamviewer/tv_bin/desktop/TeamViewer.svg $out/share/icons/hicolor/scalable/apps/TeamViewer.svg
+
+    sed -i "s,/opt/teamviewer,$out/share/teamviewer,g" $out/share/teamviewer/tv_bin/desktop/com.teamviewer.*.desktop
+
+    substituteInPlace $out/share/teamviewer/tv_bin/script/tvw_aux \
+      --replace '/lib64/ld-linux-x86-64.so.2' '${glibc.out}/lib/ld-linux-x86-64.so.2'
+    substituteInPlace $out/share/teamviewer/tv_bin/script/tvw_config \
+      --replace '/var/run/' '/run/'
+  '';
+
+  makeWrapperArgs = [
+    "--prefix PATH : ${
+      lib.makeBinPath [
+        getconf
+        coreutils
+      ]
+    }"
+    "--prefix LD_LIBRARY_PATH : ${
+      lib.makeLibraryPath [
+        libxrandr
+        libx11
+        libxext
+        libxdamage
+        libxtst
+        libsm
+        libxfixes
+        dbus
+        icu63
+      ]
+    }"
+  ];
+
+  postFixup = ''
+    wrapProgram $out/share/teamviewer/tv_bin/teamviewerd ''${makeWrapperArgs[@]}
+    # tv_bin/script/teamviewer runs tvw_main which runs tv_bin/TeamViewer
+    wrapProgram $out/share/teamviewer/tv_bin/script/teamviewer ''${makeWrapperArgs[@]} ''${qtWrapperArgs[@]}
+    wrapProgram $out/share/teamviewer/tv_bin/teamviewer-config ''${makeWrapperArgs[@]} ''${qtWrapperArgs[@]}
+    wrapProgram $out/share/teamviewer/tv_bin/TeamViewer_Desktop ''${makeWrapperArgs[@]} ''${qtWrapperArgs[@]}
+  '';
+
+  dontStrip = true;
+  dontWrapQtApps = true;
+  preferLocalBuild = true;
+
+  passthru.updateScript = ./update-teamviewer.sh;
+
+  meta = {
+    homepage = "https://www.teamviewer.com";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    description = "Desktop sharing application, providing remote support and online meetings";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    maintainers = with lib.maintainers; [
+      jraygauthier
+      gador
+      c4patino
+    ];
+  };
+}
diff --git a/pkgs/by-name/te/teamviewer/update-teamviewer.sh b/pkgs/by-name/te/teamviewer/update-teamviewer.sh
new file mode 100755
index 000000000000..732a44a30b7f
--- /dev/null
+++ b/pkgs/by-name/te/teamviewer/update-teamviewer.sh
@@ -0,0 +1,23 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash curl gnugrep jq nix nix-prefetch nix-prefetch-scripts common-updater-scripts
+
+set -euo pipefail
+
+current_version=$(nix eval --raw -f . teamviewer.version)
+latest_version=$(curl -s https://www.teamviewer.com/en-us/download/portal/linux/ | grep -oP 'Current version: <span data-dl-version-label>\K[0-9]+\.[0-9]+\.[0-9]+')
+
+echo "current version: $current_version"
+echo "latest version:  $latest_version"
+
+if [[ "$latest_version" == "$current_version" ]]; then
+  echo "package is up-to-date"
+  exit 0
+fi
+
+update-source-version teamviewer "$latest_version"
+
+systems=$(nix eval --json -f . teamviewer.meta.platforms | jq --raw-output '.[]')
+for system in $systems; do
+  hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url $(nix eval --raw -f . teamviewer.src.url --system "$system")))
+  update-source-version teamviewer $latest_version $hash --system=$system --ignore-same-version --ignore-same-hash
+done
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cb5759dcc792..527299b29868 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3512,8 +3512,6 @@ with pkgs;
     youtube-dl = yt-dlp;
   };
 
-  teamviewer = libsForQt5.callPackage ../applications/networking/remote/teamviewer { };
-
   buildTeleport = callPackage ../build-support/teleport { };
 
   telepresence = callPackage ../tools/networking/telepresence {
