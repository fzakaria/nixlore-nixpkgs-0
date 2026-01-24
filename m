From: "Siddhant Misra" <me@flaxeneel2.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hayase: init at 6.4.50
Date: Sat, 24 Jan 2026 17:18:51 +0000
Message-ID: <483405.patch.7a9df48193f2@nixpkgs.nixlore.dev>
In-Reply-To: <483405@nixpkgs.nixlore.dev>
References: <483405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483405/commits/7a9df48193f233571548c72446213cc6f3ec97bf
X-GitHub-Login: flaxeneel2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hayase/package.nix | 55 ++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ha/hayase/package.nix

diff --git a/pkgs/by-name/ha/hayase/package.nix b/pkgs/by-name/ha/hayase/package.nix
new file mode 100644
index 000000000000..595160395993
--- /dev/null
+++ b/pkgs/by-name/ha/hayase/package.nix
@@ -0,0 +1,55 @@
+{
+  pkgs,
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+
+let
+  pname = "hayase";
+  version = "6.4.50";
+
+  src = pkgs.fetchurl {
+    url = "https://api.hayase.watch/files/linux-hayase-${version}-linux.AppImage";
+    hash = "sha256-uHtTMlbE53UrKAirEbyn/9dSGZjoCkVpkXE+y4ye1Ko=";
+  };
+in
+pkgs.appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraPkgs =
+    pkgs: with pkgs; [
+      alsa-lib
+      at-spi2-atk
+      atk
+      cairo
+      cups
+      dbus
+      gdk-pixbuf
+      gtk3
+      libdrm
+      libglvnd
+      libsecret
+      mesa
+      nspr
+      nss
+      pango
+      xorg.libX11
+      xorg.libXcursor
+      xorg.libXdamage
+      xorg.libXext
+      xorg.libXfixes
+      xorg.libXi
+      xorg.libXrender
+      xorg.libxshmfence
+      xorg.libXtst
+    ];
+
+  meta = {
+    description = "Hayase is a bring your own torrent streaming application primarily geared towards anime watchers";
+    homepage = "https://hayase.watch";
+    license = lib.licenses.bsl11;
+    maintainers = [ lib.maintainers.flaxeneel2 ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
