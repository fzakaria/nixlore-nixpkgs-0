From: "sharifmdathar" <116189751+sharifmdathar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] helium-browser: init at 0.7.1.1
Date: Sun, 07 Dec 2025 13:02:51 +0000
Message-ID: <468671.patch.e1687bea43ce@nixpkgs.nixlore.dev>
In-Reply-To: <468671@nixpkgs.nixlore.dev>
References: <468671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468671/commits/e1687bea43cecd7b8ddcd743d56c90371dca146b
X-GitHub-Login: sharifmdathar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/helium-browser/default.nix       | 80 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 82 insertions(+)
 create mode 100644 pkgs/applications/networking/browsers/helium-browser/default.nix

diff --git a/pkgs/applications/networking/browsers/helium-browser/default.nix b/pkgs/applications/networking/browsers/helium-browser/default.nix
new file mode 100644
index 000000000000..8976aadd24d3
--- /dev/null
+++ b/pkgs/applications/networking/browsers/helium-browser/default.nix
@@ -0,0 +1,80 @@
+nix
+{ lib
+, stdenv
+, appimageTools
+, fetchurl
+, makeWrapper
+, gtk3
+, libGL
+, libxkbcommon
+, xorg
+, nss
+, nspr
+, atk
+, at-spi2-atk
+, cups
+, dbus
+, libdrm
+, libxshmfence
+, mesa
+, pango
+, cairo
+, gdk-pixbuf
+, glib
+, alsa-lib
+, expat
+, fontconfig
+, freetype
+}:
+
+appimageTools.wrapType2 {
+  pname = "helium-browser";
+  version = "0.7.1.1";
+
+  src = fetchurl {
+    url = "https://github.com/imputnet/helium-linux/releases/download/0.7.1.1/helium-0.7.1.1-x86_64.AppImage";
+    hash = "sha256-spUogmjv+RNjtuDs5tY7vXFgKR62qUb85Gj/bERCza4=";
+  };
+
+  extraPkgs = pkgs: with pkgs; [
+    gtk3
+    libGL
+    libxkbcommon
+    xorg.libX11
+    xorg.libXcomposite
+    xorg.libXdamage
+    xorg.libXext
+    xorg.libXfixes
+    xorg.libXrandr
+    xorg.libXrender
+    xorg.libxcb
+    xorg.libXcursor
+    xorg.libXi
+    xorg.libXScrnSaver
+    nss
+    nspr
+    atk
+    at-spi2-atk
+    cups
+    dbus
+    libdrm
+    libxshmfence
+    mesa
+    pango
+    cairo
+    gdk-pixbuf
+    glib
+    alsa-lib
+    expat
+    fontconfig
+    freetype
+  ];
+
+  meta = with lib; {
+    description = "Internet without interruptions - A privacy-focused browser";
+    homepage = "https://github.com/imputnet/helium-linux";
+    license = licenses.gpl3Only;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ sharifmdathar ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b6b7e589cf8f..8e423093354b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10952,6 +10952,8 @@ with pkgs;
     pname = "floorp-bin";
   };
 
+  helium-browser = callPackage ../applications/networking/browsers/helium-browser { };
+
   formiko =
     with python3Packages;
     callPackage ../applications/editors/formiko {
