From: "Laurids33" <laurids.dechow@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opera: init at 129.0.5823.28
Date: Sat, 28 Mar 2026 20:46:17 +0000
Message-ID: <504489.patch.fef59eb6fd63@nixpkgs.nixlore.dev>
In-Reply-To: <504489@nixpkgs.nixlore.dev>
References: <504489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504489/commits/fef59eb6fd638f5e05aed648f124df5f096e6f1a
X-GitHub-Login: Laurids33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   |   2 +-
 pkgs/by-name/op/opera/package.nix | 131 ++++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix        |   1 -
 3 files changed, 132 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/op/opera/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8ce200d08833..a5672835e883 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14915,7 +14915,7 @@
   laurids = {
     email = "laurids.dechow@gmail.com";
     github = "Laurids33";
-    githubId = 187098082; 
+    githubId = 187098082;
     name = "Laurids Dechow";
   };
   lavafroth = {
diff --git a/pkgs/by-name/op/opera/package.nix b/pkgs/by-name/op/opera/package.nix
new file mode 100644
index 000000000000..ca17711443ab
--- /dev/null
+++ b/pkgs/by-name/op/opera/package.nix
@@ -0,0 +1,131 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  dpkg,
+  autoPatchelfHook,
+  makeWrapper,
+  alsa-lib,
+  at-spi2-atk,
+  at-spi2-core,
+  atk,
+  cairo,
+  cups,
+  dbus,
+  expat,
+  fontconfig,
+  freetype,
+  glib,
+  gtk3,
+  libdrm,
+  libnotify,
+  libuuid,
+  mesa,
+  nspr,
+  nss,
+  pango,
+  systemd,
+  wayland,
+  libva,
+  curl,
+  libGL,
+  xorg,
+  vivaldi-ffmpeg-codecs,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "opera";
+  version = "129.0.5823.28";
+
+  src = fetchurl {
+    url = "https://get.geo.opera.com/pub/opera/desktop/${finalAttrs.version}/linux/opera-stable_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-1hIxbv0tU6SnGDFu4fN+syt1sbASfJnZwmQXao/ehIY=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    alsa-lib
+    at-spi2-atk
+    at-spi2-core
+    atk
+    cairo
+    cups
+    dbus
+    expat
+    fontconfig
+    freetype
+    glib
+    gtk3
+    libdrm
+    libnotify
+    libuuid
+    mesa
+    nspr
+    nss
+    pango
+    systemd
+    wayland
+    libva
+    curl
+    libGL
+    vivaldi-ffmpeg-codecs
+  ]
+  ++ (with xorg; [
+    libX11
+    libXScrnSaver
+    libXcomposite
+    libXcursor
+    libXdamage
+    libXext
+    libXfixes
+    libXi
+    libXrandr
+    libXrender
+    libXtst
+    libxcb
+  ]);
+
+  autoPatchelfIgnoreMissingDeps = [
+    "libQt5Widgets.so.5"
+    "libQt5Gui.so.5"
+    "libQt5Core.so.5"
+    "libQt6Widgets.so.6"
+    "libQt6Gui.so.6"
+    "libQt6Core.so.6"
+  ];
+
+  unpackPhase = "dpkg-deb -x $src .";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r usr/* $out/
+
+    mkdir -p $out/lib/x86_64-linux-gnu/opera/
+    ln -sf ${vivaldi-ffmpeg-codecs}/lib/libffmpeg.so $out/lib/x86_64-linux-gnu/opera/libffmpeg.so
+
+    wrapProgram $out/bin/opera \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}" \
+      --add-flags "--ffmpeg-directory=${vivaldi-ffmpeg-codecs}/lib" \
+      --add-flags "--password-store=basic"
+
+    substituteInPlace $out/share/applications/opera.desktop \
+      --replace "Exec=opera" "Exec=$out/bin/opera"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Opera web browser";
+    homepage = "https://www.opera.com/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ laurids ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "opera";
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 80b655f02ed0..8267ca3e2b56 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1515,7 +1515,6 @@ mapAliases {
   opensyclWithRocm = throw "'opensyclWithRocm' has been renamed to/replaced by 'adaptivecppWithRocm'"; # Converted to throw 2025-10-27
   opentofu-ls = warnAlias "'opentofu-ls' has been renamed to 'tofu-ls'" tofu-ls; # Added 2025-06-10
   opentracing-cpp = throw "'opentracingc-cpp' has been removed as it was archived upstream in 2024"; # Added 2025-10-19
-  opera = throw "'opera' has been removed due to lack of maintenance in nixpkgs"; # Added 2025-05-19
   opusTools = warnAlias "'opusTools' has been renamed to 'opus-tools'" opus-tools; # Added 2026-02-12
   orogene = throw "'orogene' uses a wasm-specific fork of async-tar that is vulnerable to CVE-2025-62518, which is not supported by its upstream"; # Added 2025-10-24
   ortp = throw "'ortp' has been moved to 'linphonePackages.ortp'"; # Added 2025-09-20
