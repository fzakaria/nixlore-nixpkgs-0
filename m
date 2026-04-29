From: "Spectre" <elouan.fare@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waterfox: init at 6.6.12
Date: Wed, 29 Apr 2026 18:13:22 +0000
Message-ID: <514810.patch.3d0741685a89@nixpkgs.nixlore.dev>
In-Reply-To: <514810@nixpkgs.nixlore.dev>
References: <514810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514810/commits/3d0741685a89faba92cd58aaa003e7f211468ec8
X-GitHub-Login: Fare-spec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waterfox/package.nix | 112 +++++++++++++++++++++++++++
 1 file changed, 112 insertions(+)
 create mode 100644 pkgs/by-name/wa/waterfox/package.nix

diff --git a/pkgs/by-name/wa/waterfox/package.nix b/pkgs/by-name/wa/waterfox/package.nix
new file mode 100644
index 000000000000..d533709c830c
--- /dev/null
+++ b/pkgs/by-name/wa/waterfox/package.nix
@@ -0,0 +1,112 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  wrapGAppsHook3,
+  alsa-lib,
+  atk,
+  cairo,
+  dbus,
+  ffmpeg_6,
+  fontconfig,
+  freetype,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  gst_all_1,
+  libglvnd,
+  libpciaccess,
+  libx11,
+  libxcb,
+  libxcomposite,
+  libxcursor,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxi,
+  libxrandr,
+  libxrender,
+  nspr,
+  nss,
+  pango,
+  pciutils,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "waterfox";
+  version = "6.6.12";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://cdn.waterfox.com/waterfox/releases/${version}/Linux_x86_64/waterfox-${version}.tar.bz2";
+    hash = "sha256-4mEVeqGiNzO5au4LsOMc5i6UaQ/AxV9XH1ea7HAd+kU=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    alsa-lib
+    atk
+    cairo
+    dbus
+    ffmpeg_6
+    fontconfig
+    freetype
+    gdk-pixbuf
+    glib
+    gtk3
+    gst_all_1.gstreamer
+    gst_all_1.gst-libav
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-ugly
+    libglvnd
+    libpciaccess
+    libx11
+    libxcb
+    libxcomposite
+    libxcursor
+    libxdamage
+    libxext
+    libxfixes
+    libxi
+    libxrandr
+    libxrender
+    nspr
+    nss
+    pango
+    pciutils
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/waterfox
+    cp -r ./* $out/lib/waterfox
+
+    chmod +x $out/lib/waterfox/waterfox
+
+    mkdir -p $out/bin
+
+    makeWrapper $out/lib/waterfox/waterfox $out/bin/waterfox \
+      --prefix LD_LIBRARY_PATH : "$out/lib/waterfox:${lib.makeLibraryPath buildInputs}" \
+      --set MOZ_SYSTEM_FFMPEG "1"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Privacy-focused browser based on Firefox";
+    homepage = "https://www.waterfox.net/";
+    license = licenses.mpl20;
+    platforms = platforms.linux;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    mainProgram = "waterfox";
+  };
+}
