From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/24] keybase-gui: migrate to by-name
Date: Mon, 27 Apr 2026 13:46:02 +0000
Message-ID: <514031.patch.ae9efd673bcf@nixpkgs.nixlore.dev>
In-Reply-To: <514031@nixpkgs.nixlore.dev>
References: <514031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514031/commits/ae9efd673bcf59183f78fa9e09a0b322294dbaea
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keybase-gui/package.nix | 162 ++++++++++++++++++++++++
 pkgs/tools/security/keybase/gui.nix     | 162 ------------------------
 pkgs/top-level/all-packages.nix         |   2 -
 3 files changed, 162 insertions(+), 164 deletions(-)
 create mode 100644 pkgs/by-name/ke/keybase-gui/package.nix
 delete mode 100644 pkgs/tools/security/keybase/gui.nix

diff --git a/pkgs/by-name/ke/keybase-gui/package.nix b/pkgs/by-name/ke/keybase-gui/package.nix
new file mode 100644
index 000000000000..dc3ae3bec622
--- /dev/null
+++ b/pkgs/by-name/ke/keybase-gui/package.nix
@@ -0,0 +1,162 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  alsa-lib,
+  atk,
+  cairo,
+  cups,
+  udev,
+  libdrm,
+  libgbm,
+  dbus,
+  expat,
+  fontconfig,
+  freetype,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  libappindicator-gtk3,
+  libnotify,
+  nspr,
+  nss,
+  pango,
+  systemd,
+  libxtst,
+  libxscrnsaver,
+  libxrender,
+  libxrandr,
+  libxi,
+  libxfixes,
+  libxext,
+  libxdamage,
+  libxcursor,
+  libxcomposite,
+  libx11,
+  libxcb,
+  autoPatchelfHook,
+  wrapGAppsHook3,
+  runtimeShell,
+  gsettings-desktop-schemas,
+}:
+
+let
+  versionSuffix = "20250428154451.19f9cfeddb";
+in
+
+stdenv.mkDerivation rec {
+  pname = "keybase-gui";
+  version = "6.5.1"; # Find latest version and versionSuffix from https://prerelease.keybase.io/deb/dists/stable/main/binary-amd64/Packages
+
+  src = fetchurl {
+    url = "https://s3.amazonaws.com/prerelease.keybase.io/linux_binaries/deb/keybase_${version + "-" + versionSuffix}_amd64.deb";
+    hash = "sha256-PCKi1lavGwLbCoMTMG4h6PJTIzwRAu542eYqDDKzU4Y=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    alsa-lib
+    atk
+    cairo
+    cups
+    dbus
+    expat
+    fontconfig
+    freetype
+    gdk-pixbuf
+    glib
+    gsettings-desktop-schemas
+    gtk3
+    libappindicator-gtk3
+    libnotify
+    nspr
+    nss
+    pango
+    systemd
+    libx11
+    libxscrnsaver
+    libxcomposite
+    libxcursor
+    libxdamage
+    libxext
+    libxfixes
+    libxi
+    libxrandr
+    libxrender
+    libxtst
+    libxcb
+    libdrm
+    libgbm
+  ];
+
+  runtimeDependencies = [
+    (lib.getLib udev)
+    libappindicator-gtk3
+  ];
+
+  dontBuild = true;
+  dontConfigure = true;
+  dontPatchELF = true;
+
+  unpackPhase = ''
+    ar xf $src
+    tar xf data.tar.xz
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mv usr/share $out/share
+    mv opt/keybase $out/share/
+
+    cat > $out/bin/keybase-gui <<EOF
+    #!${runtimeShell}
+
+    checkFailed() {
+      if [ "\$NIX_SKIP_KEYBASE_CHECKS" = "1" ]; then
+        return
+      fi
+      echo "Set NIX_SKIP_KEYBASE_CHECKS=1 if you want to skip this check." >&2
+      exit 1
+    }
+
+    if [ ! -S "\$XDG_RUNTIME_DIR/keybase/keybased.sock" ]; then
+      echo "Keybase service doesn't seem to be running." >&2
+      echo "You might need to run: keybase service" >&2
+      checkFailed
+    fi
+
+    if [ -z "\$(keybase status | grep kbfsfuse)" ]; then
+      echo "Could not find kbfsfuse client in keybase status." >&2
+      echo "You might need to run: kbfsfuse" >&2
+      checkFailed
+    fi
+
+    exec $out/share/keybase/Keybase \''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}} "\$@"
+    EOF
+    chmod +x $out/bin/keybase-gui
+
+    substituteInPlace $out/share/applications/keybase.desktop \
+      --replace run_keybase $out/bin/keybase-gui
+  '';
+
+  meta = {
+    homepage = "https://www.keybase.io/";
+    description = "Keybase official GUI";
+    mainProgram = "keybase-gui";
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [
+      avaq
+      rvolosatovs
+      puffnfresh
+      np
+      shofius
+      ryand56
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.bsd3;
+  };
+}
diff --git a/pkgs/tools/security/keybase/gui.nix b/pkgs/tools/security/keybase/gui.nix
deleted file mode 100644
index dc3ae3bec622..000000000000
--- a/pkgs/tools/security/keybase/gui.nix
+++ /dev/null
@@ -1,162 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  alsa-lib,
-  atk,
-  cairo,
-  cups,
-  udev,
-  libdrm,
-  libgbm,
-  dbus,
-  expat,
-  fontconfig,
-  freetype,
-  gdk-pixbuf,
-  glib,
-  gtk3,
-  libappindicator-gtk3,
-  libnotify,
-  nspr,
-  nss,
-  pango,
-  systemd,
-  libxtst,
-  libxscrnsaver,
-  libxrender,
-  libxrandr,
-  libxi,
-  libxfixes,
-  libxext,
-  libxdamage,
-  libxcursor,
-  libxcomposite,
-  libx11,
-  libxcb,
-  autoPatchelfHook,
-  wrapGAppsHook3,
-  runtimeShell,
-  gsettings-desktop-schemas,
-}:
-
-let
-  versionSuffix = "20250428154451.19f9cfeddb";
-in
-
-stdenv.mkDerivation rec {
-  pname = "keybase-gui";
-  version = "6.5.1"; # Find latest version and versionSuffix from https://prerelease.keybase.io/deb/dists/stable/main/binary-amd64/Packages
-
-  src = fetchurl {
-    url = "https://s3.amazonaws.com/prerelease.keybase.io/linux_binaries/deb/keybase_${version + "-" + versionSuffix}_amd64.deb";
-    hash = "sha256-PCKi1lavGwLbCoMTMG4h6PJTIzwRAu542eYqDDKzU4Y=";
-  };
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    alsa-lib
-    atk
-    cairo
-    cups
-    dbus
-    expat
-    fontconfig
-    freetype
-    gdk-pixbuf
-    glib
-    gsettings-desktop-schemas
-    gtk3
-    libappindicator-gtk3
-    libnotify
-    nspr
-    nss
-    pango
-    systemd
-    libx11
-    libxscrnsaver
-    libxcomposite
-    libxcursor
-    libxdamage
-    libxext
-    libxfixes
-    libxi
-    libxrandr
-    libxrender
-    libxtst
-    libxcb
-    libdrm
-    libgbm
-  ];
-
-  runtimeDependencies = [
-    (lib.getLib udev)
-    libappindicator-gtk3
-  ];
-
-  dontBuild = true;
-  dontConfigure = true;
-  dontPatchELF = true;
-
-  unpackPhase = ''
-    ar xf $src
-    tar xf data.tar.xz
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    mv usr/share $out/share
-    mv opt/keybase $out/share/
-
-    cat > $out/bin/keybase-gui <<EOF
-    #!${runtimeShell}
-
-    checkFailed() {
-      if [ "\$NIX_SKIP_KEYBASE_CHECKS" = "1" ]; then
-        return
-      fi
-      echo "Set NIX_SKIP_KEYBASE_CHECKS=1 if you want to skip this check." >&2
-      exit 1
-    }
-
-    if [ ! -S "\$XDG_RUNTIME_DIR/keybase/keybased.sock" ]; then
-      echo "Keybase service doesn't seem to be running." >&2
-      echo "You might need to run: keybase service" >&2
-      checkFailed
-    fi
-
-    if [ -z "\$(keybase status | grep kbfsfuse)" ]; then
-      echo "Could not find kbfsfuse client in keybase status." >&2
-      echo "You might need to run: kbfsfuse" >&2
-      checkFailed
-    fi
-
-    exec $out/share/keybase/Keybase \''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}} "\$@"
-    EOF
-    chmod +x $out/bin/keybase-gui
-
-    substituteInPlace $out/share/applications/keybase.desktop \
-      --replace run_keybase $out/bin/keybase-gui
-  '';
-
-  meta = {
-    homepage = "https://www.keybase.io/";
-    description = "Keybase official GUI";
-    mainProgram = "keybase-gui";
-    platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [
-      avaq
-      rvolosatovs
-      puffnfresh
-      np
-      shofius
-      ryand56
-    ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.bsd3;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eed31299c98f..3abd30a5d6dc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2532,8 +2532,6 @@ with pkgs;
 
   kbdVlock = callPackage ../by-name/kb/kbd/package.nix { withVlock = true; };
 
-  keybase-gui = callPackage ../tools/security/keybase/gui.nix { };
-
   krunvm = callPackage ../applications/virtualization/krunvm {
     inherit (darwin) sigtool;
   };
