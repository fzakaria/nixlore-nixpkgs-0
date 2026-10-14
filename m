From: "mood" <mood.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] epic-games-launcher: init at 0.121.0
Date: Wed, 14 Oct 2026 20:50:18 +0000
Message-ID: <574139.patch.f69656dd89fb@nixpkgs.nixlore.dev>
In-Reply-To: <574139@nixpkgs.nixlore.dev>
References: <574139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574139/commits/f69656dd89fb440ee2f290dd7f197db5a0724734
X-GitHub-Login: no-mood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../ep/epic-games-launcher/package.nix        | 167 ++++++++++++++++++
 pkgs/by-name/ep/epic-games-launcher/update.sh |  26 +++
 2 files changed, 193 insertions(+)
 create mode 100644 pkgs/by-name/ep/epic-games-launcher/package.nix
 create mode 100755 pkgs/by-name/ep/epic-games-launcher/update.sh

diff --git a/pkgs/by-name/ep/epic-games-launcher/package.nix b/pkgs/by-name/ep/epic-games-launcher/package.nix
new file mode 100644
index 000000000000..7d68704c4848
--- /dev/null
+++ b/pkgs/by-name/ep/epic-games-launcher/package.nix
@@ -0,0 +1,167 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  dpkg,
+  autoPatchelfHook,
+  wrapGAppsHook3,
+  steam,
+  webkitgtk_4_1,
+  libsoup_3,
+  gtk3,
+  glib,
+  glib-networking,
+  cairo,
+  gdk-pixbuf,
+  libx11,
+  libxi,
+  dbus,
+  libGL,
+  libayatana-appindicator,
+  gsettings-desktop-schemas,
+  gst_all_1,
+  extraPkgs ? pkgs: [ ],
+  extraLibraries ? pkgs: [ ],
+  extraEnv ? { },
+}:
+
+let
+  pname = "epic-games-launcher";
+  version = "0.121.0";
+  # Build identifier that upstream appends to the version in the download path
+  build = "g81137b1";
+
+  src = fetchurl {
+    url = "https://content-download-egs.distro.on.epicgames.com/Builds/EGLv2/${version}%2B${build}/Linux/EpicGamesLauncher-x86_64.deb";
+    hash = "sha256-3qWM3eoBiEL47qbJVJ/qnJt3i89Fh13gBfaN7Bdekok=";
+  };
+
+  # The EOS SDK can't be packaged separately, as it's only downloadable behind a login.
+  unwrapped = stdenv.mkDerivation {
+    pname = "${pname}-unwrapped";
+    inherit version;
+
+    inherit src;
+
+    nativeBuildInputs = [
+      dpkg
+      autoPatchelfHook
+      wrapGAppsHook3
+    ];
+
+    buildInputs = [
+      webkitgtk_4_1
+      libsoup_3
+      gtk3
+      glib
+      glib-networking
+      cairo
+      gdk-pixbuf
+      libx11
+      dbus
+      gsettings-desktop-schemas
+      stdenv.cc.cc.lib
+    ]
+    ++ (with gst_all_1; [
+      gst-plugins-base
+      gst-plugins-good
+      gst-plugins-bad
+      gst-libav
+    ]);
+
+    # Loaded with dlopen
+    runtimeDependencies = [
+      libayatana-appindicator
+      libGL
+      libxi
+    ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out
+      cp -r usr/{bin,lib,share} $out/
+      rm -r $out/share/doc
+      substituteInPlace $out/share/applications/epic-games-launcher.desktop \
+        --replace-fail 'Exec=EpicGamesLauncher' 'Exec=epic-games-launcher'
+
+      runHook postInstall
+    '';
+  };
+in
+# Windows games run through GE-Proton, which the launcher downloads itself.
+# Its `proton` script is `#!/usr/bin/env python3` and needs the same
+# multiarch FHS as Steam, so use Steam's runtime env like `heroic` does.
+steam.buildRuntimeEnv {
+  inherit pname version;
+
+  # A subset of the env `heroic` used before switching to `umu-run`.
+  # Only 64-bit, since PROTON_USE_WOW64 is set below.
+  extraPkgs =
+    pkgs:
+    with pkgs;
+    [
+      python3
+      xrandr
+      gamemode
+      mangohud
+      SDL2
+      libxcomposite
+      libxxf86vm
+      libgcrypt
+    ]
+    ++ extraPkgs pkgs;
+  inherit extraLibraries;
+
+  extraEnv = {
+    EGL_DISABLE_SELF_UPDATE = "1";
+    # The env only provides 64-bit libraries, which is all Wine's new WoW64 mode needs.
+    # The launcher doesn't always enable it by itself.
+    PROTON_USE_WOW64 = "1";
+  }
+  // extraEnv;
+
+  runScript = "${unwrapped}/bin/EpicGamesLauncher";
+
+  privateTmp = false;
+
+  extraInstallCommands = ''
+    mkdir -p $out/share
+    ln -s ${unwrapped}/share/applications $out/share
+    ln -s ${unwrapped}/share/icons $out/share
+  '';
+
+  passthru = {
+    inherit src unwrapped;
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    description = "Desktop client for the Epic Games Store";
+    longDescription = ''
+      Extra packages can be added to the runtime env games run in, for less common
+      GE-Proton features or native Linux games:
+      ```nix
+      pkgs.epic-games-launcher.override {
+        extraPkgs = pkgs: with pkgs; [
+          samba4 # ntlm_auth, netapi
+          unixODBC
+          cabextract unzip p7zip # winetricks
+        ];
+        # To let the launcher decide whether to use WoW64, which then needs
+        # 32-bit libraries through `extraLibraries`:
+        # extraEnv.PROTON_USE_WOW64 = "0";
+      }
+      ```
+      For a broader set, see the env `heroic` used before switching to `umu-run`
+      (its `multiPkgs` go in `extraLibraries`):
+      https://github.com/NixOS/nixpkgs/blob/55432fae0e465683ea71bc18bd43334471ca0e0f/pkgs/by-name/he/heroic/package.nix
+    '';
+    homepage = "https://launcher.epicgames.com/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ no-mood ];
+    mainProgram = "epic-games-launcher";
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
diff --git a/pkgs/by-name/ep/epic-games-launcher/update.sh b/pkgs/by-name/ep/epic-games-launcher/update.sh
new file mode 100755
index 000000000000..5bba6a898cd0
--- /dev/null
+++ b/pkgs/by-name/ep/epic-games-launcher/update.sh
@@ -0,0 +1,26 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl common-updater-scripts
+
+set -euo pipefail
+
+# The public download link always points to the latest build and redirects
+# to a versioned URL like .../Builds/EGLv2/<version>%2B<build>/Linux/...
+location=$(curl -sI https://launcher-public-service-prod06.ol.epicgames.com/launcher/api/installer/download/EpicGamesLauncher-x86_64.deb \
+  | grep -i '^location:' | tr -d '\r')
+
+if [[ ! $location =~ /Builds/EGLv2/([^/]+)%2B([^/]+)/Linux/ ]]; then
+  echo "unexpected redirect: $location" >&2
+  exit 1
+fi
+version=${BASH_REMATCH[1]}
+build=${BASH_REMATCH[2]}
+
+current=$(nix-instantiate --eval --raw -A epic-games-launcher.version)
+if [[ $version == "$current" ]]; then
+  echo "epic-games-launcher is already up to date ($version)"
+  exit 0
+fi
+
+file=$(dirname "${BASH_SOURCE[0]}")/package.nix
+sed -i "s/build = \"[^\"]*\";/build = \"$build\";/" "$file"
+update-source-version epic-games-launcher "$version"
