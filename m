From: "Ali Heydari" <aliheidary1381@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tabby-terminal: init at 1.0.230
Date: Tue, 21 Jul 2026 01:40:16 +0000
Message-ID: <544039.patch.07d4753d90c2@nixpkgs.nixlore.dev>
In-Reply-To: <544039@nixpkgs.nixlore.dev>
References: <544039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544039/commits/07d4753d90c2c0a7b55f25f7fda65c421f1836a4
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tabby-terminal/package.nix | 153 +++++++++++++++++++++
 1 file changed, 153 insertions(+)
 create mode 100644 pkgs/by-name/ta/tabby-terminal/package.nix

diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
new file mode 100644
index 000000000000..2bd2751abe53
--- /dev/null
+++ b/pkgs/by-name/ta/tabby-terminal/package.nix
@@ -0,0 +1,153 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  dpkg,
+  autoPatchelfHook,
+  wrapGAppsHook3,
+  glib,
+  gtk3,
+  gsettings-desktop-schemas,
+  nss,
+  nspr,
+  dbus,
+  at-spi2-atk,
+  cups,
+  cairo,
+  pango,
+  atk,
+  libdrm,
+  mesa,
+  libglvnd,
+  libxkbcommon,
+  alsa-lib,
+  expat,
+  libnotify,
+  libsecret,
+  libappindicator,
+  libx11,
+  libxcomposite,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxrandr,
+  libxcb,
+  libxtst,
+}:
+
+let
+  version = "1.0.230";
+
+  platformInfo = {
+    "x86_64-linux" = {
+      url = "https://github.com/Eugeny/tabby/releases/download/v${version}/tabby-${version}-linux-x64.deb";
+      hash = "sha256-ZDyUIADOS2vvfRX485ae7Q7fhtGG24vsDRRMnlAqnQk=";
+    };
+    "aarch64-linux" = {
+      url = "https://github.com/Eugeny/tabby/releases/download/v${version}/tabby-${version}-linux-arm64.deb";
+      hash = "sha256-HjSW9oaFVI7Pb+dYX0Yd6wFQX9DkZ6nKic3KZ+6RSmQ=";
+    };
+  };
+
+  selectedPlatform =
+    platformInfo.${stdenv.hostPlatform.system}
+      or (throw "Unsupported platform: ${stdenv.hostPlatform.system}");
+in
+
+stdenv.mkDerivation {
+  pname = "tabby";
+  inherit version;
+
+  src = fetchurl {
+    url = selectedPlatform.url;
+    hash = selectedPlatform.hash;
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    gsettings-desktop-schemas
+    nss
+    nspr
+    dbus
+    at-spi2-atk
+    cups
+    cairo
+    pango
+    atk
+    libdrm
+    mesa
+    libglvnd
+    libxkbcommon
+    alsa-lib
+    expat
+    libnotify
+    libsecret
+    libappindicator
+    libx11
+    libxcomposite
+    libxdamage
+    libxext
+    libxfixes
+    libxrandr
+    libxcb
+    libxtst
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+    dpkg-deb -x $src .
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/opt
+    cp -r opt/Tabby $out/opt/
+
+    mkdir -p $out/share
+    cp -r usr/share/applications $out/share/
+    cp -r usr/share/icons $out/share/
+
+    mkdir -p $out/bin
+    ln -s $out/opt/Tabby/tabby $out/bin/tabby
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    rm $out/opt/Tabby/resources/app.asar.unpacked/node_modules/@serialport/bindings-cpp/prebuilds/linux-x64/node.napi.musl.node
+    substituteInPlace $out/share/applications/tabby.desktop --replace "/opt/Tabby/tabby" "tabby"
+  '';
+
+  gappsWrapperArgs = [
+    "--prefix LD_LIBRARY_PATH : ${
+      lib.makeLibraryPath [
+        mesa
+        libglvnd
+      ]
+    }"
+  ];
+
+  meta = {
+    description = "Terminal for a modern age";
+    homepage = "https://tabby.sh/";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.aliheidary1381 ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    mainProgram = "tabby";
+  };
+}
