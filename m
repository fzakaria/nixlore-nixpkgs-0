From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hytale-launcher: init
Date: Tue, 28 Apr 2026 19:47:04 +0000
Message-ID: <514526.patch.68aad6082fd6@nixpkgs.nixlore.dev>
In-Reply-To: <514526@nixpkgs.nixlore.dev>
References: <514526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514526/commits/68aad6082fd687d6d81cfae3a9bdae176b5852b5
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hytale-launcher/package.nix | 100 ++++++++++++++++++++
 1 file changed, 100 insertions(+)
 create mode 100644 pkgs/by-name/hy/hytale-launcher/package.nix

diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix
new file mode 100644
index 000000000000..b1ac74398a30
--- /dev/null
+++ b/pkgs/by-name/hy/hytale-launcher/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  writeShellApplication,
+
+  coreutils,
+  curl,
+  flatpak,
+  libnotify,
+
+  copyDesktopItems,
+  makeDesktopItem,
+
+  extraEnvironment ? { },
+  ...
+}:
+let
+  environment = {
+    __NV_DISABLE_EXPLICIT_SYNC = "1";
+    WEBKIT_DISABLE_DMABUF_RENDERER = "1";
+    DESKTOP_STARTUP_ID = "com.hypixel.HytaleLauncher";
+  }
+  // extraEnvironment;
+  toFlatpakEnvArg = (var: lib.escapeShellArg "--env=${var.name}=${var.value}");
+in
+writeShellApplication {
+  name = "hytale-launcher";
+
+  runtimeInputs = [
+    coreutils
+    curl
+    flatpak
+    libnotify
+  ];
+
+  text = ''
+    if ! flatpak info --user com.hypixel.HytaleLauncher >/dev/null 2>&1; then
+      notify-send "Hytale Launcher" "[Nix] Installing Hytale Launcher for the first time with Flatpak..." || true
+
+      logs="$(mktemp /tmp/nix-hytale-launcher-XXXXX.log || true)"
+
+      if ! (
+        tmp="$(mktemp /tmp/XXXXX.flatpak)" &&
+          curl -o "$tmp" https://launcher.hytale.com/builds/release/linux/amd64/hytale-launcher-latest.flatpak &&
+          flatpak install --user --noninteractive --bundle "$tmp"
+      ) 2>&1 | tee "$logs"; then
+        notify-send "Hytale Launcher" "[Nix] Installing Hytale Launcher for failed! Logs in $logs"
+        exit 1
+      fi
+    fi
+
+    flatpak run --user \
+      ${lib.concatMapStringsSep " " toFlatpakEnvArg (lib.attrsToList environment)} \
+      com.hypixel.HytaleLauncher
+  '';
+
+  derivationArgs = {
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    nativeBuildInputs = [ copyDesktopItems ];
+    desktopItems = lib.singleton (makeDesktopItem {
+      name = "com.hypixel.HytaleLauncher";
+      desktopName = "Hytale Launcher";
+      genericName = "Launcher for sandbox block game";
+      exec = "hytale-launcher";
+      categories = [ "Game" ];
+      startupWMClass = "com.hypixel.HytaleLauncher";
+    });
+
+    # HACK: writeShellApplication doesn't run all phases by default, so we
+    # inject installPhase in checkPhase...
+    postCheck = "runPhase installPhase";
+
+    meta = {
+      description = "Official launcher for Hytale";
+      longDescription = ''
+        Official launcher for Hytale, an upcoming block-based game from Hypixel Studios.
+
+        NOTE: This package is a simply a script which downloads and installs
+        the Hytale launcher flatpak at *runtime*. From the first install, the
+        launcher version is managed entirely by the Hytale launcher itself,
+        meaning this package is **not reproducible**.
+
+        See discussions on [this pull request](https://github.com/NixOS/nixpkgs/pull/479368)
+        for more context on why this method was chosen.
+      '';
+      homepage = "https://hytale.com";
+      license = lib.licenses.unfree;
+      maintainers = with lib.maintainers; [
+        gepbird
+        karol-broda
+        liquidnya
+        dtomvan
+      ];
+      mainProgram = "hytale-launcher";
+      platforms = [ "x86_64-linux" ];
+      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    };
+  };
+}
