From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/31] zettlr: move to by-name
Date: Thu, 21 Aug 2025 08:33:58 +0000
Message-ID: <435514.patch.859f3347e3b1@nixpkgs.nixlore.dev>
In-Reply-To: <435514@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514/commits/859f3347e3b16f4efd78336159b86854e356e3fc
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/zettlr/default.nix |  8 ----
 pkgs/applications/misc/zettlr/generic.nix | 48 -----------------------
 pkgs/by-name/ze/zettlr/package.nix        | 48 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 -
 4 files changed, 48 insertions(+), 58 deletions(-)
 delete mode 100644 pkgs/applications/misc/zettlr/default.nix
 delete mode 100644 pkgs/applications/misc/zettlr/generic.nix
 create mode 100644 pkgs/by-name/ze/zettlr/package.nix

diff --git a/pkgs/applications/misc/zettlr/default.nix b/pkgs/applications/misc/zettlr/default.nix
deleted file mode 100644
index 1fdbe190ce82..000000000000
--- a/pkgs/applications/misc/zettlr/default.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-{ callPackage }:
-
-builtins.mapAttrs (pname: attrs: callPackage ./generic.nix (attrs // { inherit pname; })) {
-  zettlr = {
-    version = "3.4.4";
-    hash = "sha256-ApgmHl9WoAmWl03tqv01D0W8orja25f7KZUFLhlZloQ=";
-  };
-}
diff --git a/pkgs/applications/misc/zettlr/generic.nix b/pkgs/applications/misc/zettlr/generic.nix
deleted file mode 100644
index 76c4cf9c7463..000000000000
--- a/pkgs/applications/misc/zettlr/generic.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  pname,
-  version,
-  hash,
-  appimageTools,
-  lib,
-  fetchurl,
-  makeWrapper,
-}:
-
-# Based on https://gist.github.com/msteen/96cb7df66a359b827497c5269ccbbf94 and joplin-desktop nixpkgs.
-let
-  src = fetchurl {
-    url = "https://github.com/Zettlr/Zettlr/releases/download/v${version}/Zettlr-${version}-x86_64.appimage";
-    inherit hash;
-  };
-  appimageContents = appimageTools.extractType2 {
-    inherit pname version src;
-  };
-in
-appimageTools.wrapType2 rec {
-  inherit pname version src;
-
-  extraPkgs = pkgs: [
-    pkgs.texliveMedium
-    pkgs.pandoc
-  ];
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  extraInstallCommands = ''
-    wrapProgram $out/bin/zettlr \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
-    install -m 444 -D ${appimageContents}/Zettlr.desktop $out/share/applications/Zettlr.desktop
-    install -m 444 -D ${appimageContents}/Zettlr.png $out/share/icons/hicolor/512x512/apps/Zettlr.png
-    substituteInPlace $out/share/applications/Zettlr.desktop \
-      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
-  '';
-
-  meta = {
-    description = "Markdown editor for writing academic texts and taking notes";
-    homepage = "https://www.zettlr.com";
-    platforms = [ "x86_64-linux" ];
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ tfmoraes ];
-    mainProgram = "zettlr";
-  };
-}
diff --git a/pkgs/by-name/ze/zettlr/package.nix b/pkgs/by-name/ze/zettlr/package.nix
new file mode 100644
index 000000000000..fe3905ec75b3
--- /dev/null
+++ b/pkgs/by-name/ze/zettlr/package.nix
@@ -0,0 +1,48 @@
+{
+  appimageTools,
+  lib,
+  fetchurl,
+  makeWrapper,
+}:
+
+# Based on https://gist.github.com/msteen/96cb7df66a359b827497c5269ccbbf94 and joplin-desktop nixpkgs.
+let
+  pname = "zettlr";
+  version = "3.4.4";
+
+  src = fetchurl {
+    url = "https://github.com/Zettlr/Zettlr/releases/download/v${version}/Zettlr-${version}-x86_64.appimage";
+    hash = "sha256-ApgmHl9WoAmWl03tqv01D0W8orja25f7KZUFLhlZloQ=";
+  };
+  appimageContents = appimageTools.extractType2 {
+    inherit pname version src;
+  };
+in
+appimageTools.wrapType2 rec {
+  inherit pname version src;
+
+  extraPkgs = pkgs: [
+    pkgs.texliveMedium
+    pkgs.pandoc
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  extraInstallCommands = ''
+    wrapProgram $out/bin/zettlr \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+    install -m 444 -D ${appimageContents}/Zettlr.desktop $out/share/applications/Zettlr.desktop
+    install -m 444 -D ${appimageContents}/Zettlr.png $out/share/icons/hicolor/512x512/apps/Zettlr.png
+    substituteInPlace $out/share/applications/Zettlr.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
+  '';
+
+  meta = {
+    description = "Markdown editor for writing academic texts and taking notes";
+    homepage = "https://www.zettlr.com";
+    platforms = [ "x86_64-linux" ];
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ tfmoraes ];
+    mainProgram = "zettlr";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 48464b8d7a57..0fcc3dcd6c43 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16020,8 +16020,6 @@ with pkgs;
 
   sieveshell = with python3.pkgs; toPythonApplication managesieve;
 
-  inherit (callPackage ../applications/misc/zettlr { }) zettlr;
-
   swift-corelibs-libdispatch = swiftPackages.Dispatch;
 
   aitrack = libsForQt5.callPackage ../applications/misc/aitrack { };
