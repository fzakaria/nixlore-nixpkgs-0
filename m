From: "shobu" <shobu13@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fladder: init at version 0.7.5
Date: Mon, 13 Oct 2025 14:49:02 +0000
Message-ID: <451694.patch.f4540628fb74@nixpkgs.nixlore.dev>
In-Reply-To: <451694@nixpkgs.nixlore.dev>
References: <451694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451694/commits/f4540628fb7492437d75973e1c8226ad090023a2
X-GitHub-Login: shobu13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add fladder package to nixpkgs, built from the appimage

linter
---
 pkgs/by-name/fl/fladder/package.nix | 61 +++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/fl/fladder/package.nix

diff --git a/pkgs/by-name/fl/fladder/package.nix b/pkgs/by-name/fl/fladder/package.nix
new file mode 100644
index 000000000000..f25eec29d787
--- /dev/null
+++ b/pkgs/by-name/fl/fladder/package.nix
@@ -0,0 +1,61 @@
+{
+  fetchurl,
+  appimageTools,
+  makeDesktopItem,
+
+  xdg-user-dirs,
+  mpv-unwrapped,
+  libepoxy,
+  stdenv,
+  lib,
+}:
+let
+  pname = "fladder";
+  version = "0.7.5";
+  src = fetchurl {
+    url = "https://github.com/DonutWare/Fladder/releases/download/v${version}/Fladder-Linux-${version}.AppImage";
+    hash = "sha256:6955e7634d29c588991ed19f24c837e3cb6a51be80a7e0ca152f443c4f92add3";
+  };
+  appImageContent = appimageTools.extract { inherit pname version src; };
+  desktopItem = makeDesktopItem {
+    name = "nl.jknaapen.fladder";
+    desktopName = "Fladder";
+    genericName = "Video Player";
+    exec = "fladder";
+    icon = "fladder";
+    startupWMClass = "fladder";
+    comment = "A Simple Jellyfin frontend built on top of Flutter";
+    categories = [
+      "AudioVideo"
+      "Video"
+      "Player"
+    ];
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+  extraPkgs = pkgs: [
+    xdg-user-dirs
+    mpv-unwrapped
+    libepoxy
+  ];
+
+  extraInstallCommands = ''
+    mkdir -p $out/share/applications/
+    install -Dm444 ${appImageContent}/fladder_icon_desktop.png \
+      $out/share/icons/hicolor/scalable/apps/fladder.png
+    cp ${desktopItem}/share/applications/*.desktop $out/share/applications/
+  '';
+
+  meta = {
+    # Fladder depends on `ìsar`, which for Linux is only compiled for x86_64. https://github.com/jmshrv/finamp/issues/766
+    # stolen from finamp
+    broken = stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isx86_64;
+    description = "A Simple Jellyfin frontend built on top of Flutter";
+    homepage = "https://github.com/DonutWare/Fladder";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ serhao ];
+    mainProgram = "fladder";
+    platforms = lib.platforms.linux;
+  };
+}
