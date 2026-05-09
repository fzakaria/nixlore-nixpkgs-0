From: "Nils-Ritter" <Nils-Ritter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helium-browser: init at 0.11.3.2
Date: Sat, 09 May 2026 10:45:55 +0000
Message-ID: <518351.patch.0b6dfe07cd8f@nixpkgs.nixlore.dev>
In-Reply-To: <518351@nixpkgs.nixlore.dev>
References: <518351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518351/commits/0b6dfe07cd8f9f7c95247106aeae947e4bbd4b86
X-GitHub-Login: Nils-Ritter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../browsers/helium-browser/default.nix       | 49 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 57 insertions(+)
 create mode 100644 pkgs/applications/networking/browsers/helium-browser/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 39d1168f859b..5460ef245bab 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -30884,5 +30884,11 @@
     githubId = 59917878;
     name = "Mathias Zhang";
   };
+  nilsritter = {
+    email = "ritter.nils@protonmail.com";
+    github = "Nils-Ritter";
+    githubId = 282257734;
+    name = "Nils Ritter";
+  };
   # keep-sorted end
 }
diff --git a/pkgs/applications/networking/browsers/helium-browser/default.nix b/pkgs/applications/networking/browsers/helium-browser/default.nix
new file mode 100644
index 000000000000..84dea0f71255
--- /dev/null
+++ b/pkgs/applications/networking/browsers/helium-browser/default.nix
@@ -0,0 +1,49 @@
+{ lib, stdenv, fetchurl, appimageTools, makeWrapper
+, gtk3, libdrm, libxshmfence, mesa, nspr, nss, libGL, xorg
+, alsa-lib, at-spi2-atk, atk, cairo, cups, dbus, expat, fontconfig
+, freetype, gdk-pixbuf, glib, gnome2, libnotify, libX11, libXcomposite
+, libXcursor, libXdamage, libXext, libXfixes, libXi, libXrandr
+, libXrender, libXScrnSaver, libXtst, pango, systemd, udev, xdg-utils
+, autoPatchelfHook }:
+
+let
+  pname = "helium-browser";
+  version = "0.11.3.2";
+  src = fetchurl {
+    url = "https://github.com/imputnet/helium-linux/releases/download/${version}/helium-${version}-x86_64.AppImage";
+    hash = "sha256-5gdyKg12ZV2hpf0RL+eoJnawuW/J8NobiG+zEA0IOHA=";
+};
+in appimageTools.wrapType2 rec {
+  inherit pname version src;
+  extraPkgs = pkgs: with pkgs; [
+    gtk3 libdrm libxshmfence mesa nspr nss
+    alsa-lib at-spi2-atk atk cairo cups dbus expat
+    fontconfig freetype gdk-pixbuf glib gnome2.GConf
+    libnotify libX11 libXcomposite libXcursor libXdamage
+    libXext libXfixes libXi libXrandr libXrender libXScrnSaver
+    libXtst pango systemd udev xdg-utils
+  ];
+
+  # Extract desktop item
+  desktopItem = appimageTools.extractDesktopItem {
+    inherit pname version;
+    src = src;
+    name = "${pname}";
+    exec = "${placeholder "out"}/bin/${pname}";
+    comment = meta.description;
+    desktopName = lib.strings.capitalize pname;
+    genericName = "Web Browser";
+    categories = [ "Network" "WebBrowser" ];
+    mimeTypes = [ "text/html" "text/xml" "application/xhtml+xml" "application/vnd.mozilla.xul+xml" ];
+  };
+
+  meta = with lib; {
+    description = "Private, fast, and honest web browser based on Chromium";
+    homepage = "https://helium.computer";
+    license = licenses.gpl3;
+    maintainers =  with maintainers; [ nilsritter ];
+    platforms = platforms.linux;
+    mainProgram = pname;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a92df04ddae7..cf1273d7b0b3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12176,4 +12176,6 @@ with pkgs;
   gpac-unstable = callPackage ../by-name/gp/gpac/package.nix {
     releaseChannel = "unstable";
   };
+
+  helium-browser = callPackage ../applications/networking/browsers/helium-browser {};
 }
