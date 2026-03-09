From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] blueberry: Remove
Date: Mon, 09 Mar 2026 14:50:23 +0000
Message-ID: <498250.patch.6c727b177b6c@nixpkgs.nixlore.dev>
In-Reply-To: <498250@nixpkgs.nixlore.dev>
References: <498250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498250/commits/6c727b177b6c37d34671af354809887a8676cb79
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux Mint itself no longer ships this.
---
 pkgs/by-name/bl/blueberry/package.nix | 100 --------------------------
 pkgs/top-level/aliases.nix            |   1 +
 2 files changed, 1 insertion(+), 100 deletions(-)
 delete mode 100644 pkgs/by-name/bl/blueberry/package.nix

diff --git a/pkgs/by-name/bl/blueberry/package.nix b/pkgs/by-name/bl/blueberry/package.nix
deleted file mode 100644
index f8c1bdedce49..000000000000
--- a/pkgs/by-name/bl/blueberry/package.nix
+++ /dev/null
@@ -1,100 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  bluez-tools,
-  gnome-bluetooth_1_0,
-  gobject-introspection,
-  libnotify,
-  pavucontrol,
-  python3Packages,
-  util-linux,
-  wrapGAppsHook3,
-  xapp,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "blueberry";
-  version = "1.4.8";
-  pyproject = false;
-
-  src = fetchFromGitHub {
-    owner = "linuxmint";
-    repo = "blueberry";
-    tag = version;
-    sha256 = "sha256-MyIjcTyKn1aC2th6fCOw4cIqrRKatk2s4QD5R9cm83A=";
-  };
-
-  nativeBuildInputs = [
-    gobject-introspection
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    bluez-tools
-    gnome-bluetooth_1_0
-    libnotify
-    util-linux
-    xapp
-  ];
-
-  pythonPath = with python3Packages; [
-    dbus-python
-    pygobject3
-    setproctitle
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out
-    cp -a etc usr/* $out
-
-    # Fix paths
-    substituteInPlace $out/bin/blueberry \
-      --replace-fail /usr/lib/blueberry $out/lib/blueberry
-    substituteInPlace $out/bin/blueberry-tray \
-      --replace-fail /usr/lib/blueberry $out/lib/blueberry
-    substituteInPlace $out/etc/xdg/autostart/blueberry-obex-agent.desktop \
-      --replace-fail /usr/lib/blueberry $out/lib/blueberry
-    substituteInPlace $out/etc/xdg/autostart/blueberry-tray.desktop \
-      --replace-fail Exec=blueberry-tray Exec=$out/bin/blueberry-tray
-    substituteInPlace $out/lib/blueberry/blueberry-obex-agent.py \
-      --replace-fail /usr/share $out/share
-    substituteInPlace $out/lib/blueberry/blueberry-tray.py \
-      --replace-fail /usr/share $out/share
-    substituteInPlace $out/lib/blueberry/blueberry.py \
-      --replace-fail '"bt-adapter"' '"${bluez-tools}/bin/bt-adapter"' \
-      --replace-fail /usr/bin/pavucontrol ${pavucontrol}/bin/pavucontrol \
-      --replace-fail /usr/lib/blueberry $out/lib/blueberry \
-      --replace-fail /usr/share $out/share
-    substituteInPlace $out/lib/blueberry/rfkillMagic.py \
-      --replace-fail /usr/bin/rfkill ${util-linux}/bin/rfkill \
-      --replace-fail /usr/sbin/rfkill ${util-linux}/bin/rfkill \
-      --replace-fail /usr/lib/blueberry $out/lib/blueberry
-    substituteInPlace $out/share/applications/blueberry.desktop \
-      --replace-fail Exec=blueberry Exec=$out/bin/blueberry
-
-    glib-compile-schemas --strict $out/share/glib-2.0/schemas
-
-    runHook postInstall
-  '';
-
-  dontWrapGApps = true;
-
-  postFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-    wrapPythonProgramsIn $out/lib "$out ''${pythonPath[*]}"
-  '';
-
-  meta = {
-    description = "Bluetooth configuration tool";
-    homepage = "https://github.com/linuxmint/blueberry";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      bobby285271
-      romildo
-    ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index eb2f7f1580fa..45d3f6e2af74 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -390,6 +390,7 @@ mapAliases {
   blender-with-packages = throw "blender-with-packages is deprecated in in favor of blender.withPackages, e.g. `blender.withPackages(ps: [ ps.foobar ])`"; # Converted to throw 2025-10-26
   blockbench-electron = throw "'blockbench-electron' has been renamed to/replaced by 'blockbench'"; # Converted to throw 2025-10-27
   bloomeetunes = throw "bloomeetunes is unmaintained and has been removed"; # Added 2025-08-26
+  blueberry = throw "'blueberry' has been removed as it is unmaintained upstream. Consider using blueman instead"; # Added 2026-03-09
   bmap-tools = throw "'bmap-tools' has been renamed to/replaced by 'bmaptool'"; # Converted to throw 2025-10-27
   bob = throw "'bob' has been removed as it is unmaintained upstream and has vulnerable dependencies."; # Added 2025-12-29
   botan2 = throw "botan2 has been removed as it is EOL"; # Added 2025-10-20
