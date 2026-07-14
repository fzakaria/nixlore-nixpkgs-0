From: "Ali Heydari" <aliheidary1381@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] tabby-terminal: init at 1.0.230
Date: Tue, 14 Jul 2026 13:04:51 +0000
Message-ID: <541791.patch.9ef16762ac58@nixpkgs.nixlore.dev>
In-Reply-To: <541791@nixpkgs.nixlore.dev>
References: <541791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541791/commits/9ef16762ac58a474db30a0d94fffea8089d44690
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix            |   6 +
 pkgs/by-name/ta/tabby-terminal/package.nix | 147 +++++++++++++++++++++
 2 files changed, 153 insertions(+)
 create mode 100644 pkgs/by-name/ta/tabby-terminal/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 54ad875454f3..e4516b3f7c3e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1411,6 +1411,12 @@
     githubId = 30437811;
     name = "Alex Andrews";
   };
+  aliheidary1381 = {
+    email = "aliheidary1381@gmail.com";
+    github = "aliheidary1381";
+    githubId = 31212739;
+    name = "Ali Heydari";
+  };
   alikindsys = {
     email = "alice@blocovermelho.org";
     github = "alikindsys";
diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
new file mode 100644
index 000000000000..d5cb384c9d76
--- /dev/null
+++ b/pkgs/by-name/ta/tabby-terminal/package.nix
@@ -0,0 +1,147 @@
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
+  libappindicator-gtk3,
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
+stdenv.mkDerivation rec {
+  pname = "tabby";
+  version = "1.0.230";
+
+  src = fetchurl {
+    url =
+      if stdenv.hostPlatform.system == "x86_64-linux" then
+        "https://github.com/Eugeny/${pname}/releases/download/v${version}/${pname}-${version}-linux-x64.deb"
+      else if stdenv.hostPlatform.system == "aarch64-linux" then
+        "https://github.com/Eugeny/${pname}/releases/download/v${version}/${pname}-${version}-linux-arm64.deb"
+      else
+        throw "Unsupported platform: ${stdenv.hostPlatform.system}";
+
+    hash =
+      if stdenv.hostPlatform.system == "x86_64-linux" then
+        "sha256-ZDyUIADOS2vvfRX485ae7Q7fhtGG24vsDRRMnlAqnQk="
+      else if stdenv.hostPlatform.system == "aarch64-linux" then
+        "sha256-HjSW9oaFVI7Pb+dYX0Yd6wFQX9DkZ6nKic3KZ+6RSmQ="
+      else
+        throw "Unsupported platform: ${stdenv.hostPlatform.system}";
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
+    libappindicator-gtk3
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
+    rm -f $out/opt/Tabby/resources/app.asar.unpacked/node_modules/@serialport/bindings-cpp/prebuilds/linux-x64/node.napi.musl.node
+    substituteInPlace $out/share/applications/tabby.desktop --replace "/opt/Tabby/tabby" "$out/bin/tabby"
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
+  meta = with lib; {
+    description = "A terminal for a modern age";
+    homepage = "https://tabby.sh/";
+    license = licenses.mit;
+    maintainers = [ maintainers.aliheidary1381 ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    mainProgram = "tabby";
+  };
+}
