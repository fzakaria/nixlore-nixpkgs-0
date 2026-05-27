From: "Sean Behan" <codebam@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antigravity-hub: init at 2.0.6
Date: Wed, 27 May 2026 01:40:00 +0000
Message-ID: <524661.patch.ab56c3f52b8e@nixpkgs.nixlore.dev>
In-Reply-To: <524661@nixpkgs.nixlore.dev>
References: <524661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524661/commits/ab56c3f52b8ef093d5a4d041fdaefb071a5eb1fe
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.5 Flash
---
 pkgs/by-name/an/antigravity-hub/package.nix | 135 ++++++++++++++++++++
 1 file changed, 135 insertions(+)
 create mode 100644 pkgs/by-name/an/antigravity-hub/package.nix

diff --git a/pkgs/by-name/an/antigravity-hub/package.nix b/pkgs/by-name/an/antigravity-hub/package.nix
new file mode 100644
index 000000000000..deae24d581ab
--- /dev/null
+++ b/pkgs/by-name/an/antigravity-hub/package.nix
@@ -0,0 +1,135 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  autoPatchelfHook,
+  wrapGAppsHook3,
+  electron,
+  makeDesktopItem,
+  copyDesktopItems,
+  asar,
+  glib,
+  nspr,
+  nss,
+  alsa-lib,
+  at-spi2-core,
+  cups,
+  libx11,
+  libxcomposite,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxrandr,
+  libxcb,
+  libxshmfence,
+  mesa,
+  systemd,
+  libdrm,
+  libgbm,
+  zlib,
+}:
+
+stdenv.mkDerivation {
+  pname = "antigravity-hub";
+  version = "2.0.6";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src =
+    let
+      select = {
+        "x86_64-linux" = {
+          url = "https://storage.googleapis.com/antigravity-public/antigravity-hub/2.0.6-5413878570549248/linux-x64/Antigravity.tar.gz";
+          hash = "sha256-rR4EU1FJsHwnAw6x6tQPTv2jiMs5AgvLuazN+0nkTMU=";
+        };
+        "aarch64-linux" = {
+          url = "https://storage.googleapis.com/antigravity-public/antigravity-hub/2.0.6-5413878570549248/linux-arm/Antigravity.tar.gz";
+          hash = "sha256-Avx/R2UFgqxyuEWFO1FN5sg+p6TNio1znhqGiNsvRak=";
+        };
+      };
+    in
+    fetchurl
+      select."${stdenv.hostPlatform.system}"
+        or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  nativeBuildInputs = [
+    makeWrapper
+    autoPatchelfHook
+    wrapGAppsHook3
+    copyDesktopItems
+    asar
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+    zlib
+    glib
+    nspr
+    nss
+    alsa-lib
+    at-spi2-core
+    cups
+    libx11
+    libxcomposite
+    libxdamage
+    libxext
+    libxfixes
+    libxrandr
+    libxcb
+    libxshmfence
+    mesa
+    systemd
+    libdrm
+    libgbm
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "antigravity-hub";
+      exec = "antigravity-hub";
+      icon = "antigravity-hub";
+      desktopName = "Antigravity Hub";
+      genericName = "Agentic Desktop Application";
+      categories = [
+        "Utility"
+        "Development"
+      ];
+    })
+  ];
+
+  sourceRoot =
+    if stdenv.hostPlatform.system == "aarch64-linux" then "Antigravity-arm64" else "Antigravity-x64";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/antigravity-hub
+    cp -r resources $out/share/antigravity-hub/
+
+    # Extract original icon from app.asar to install it
+    asar extract resources/app.asar extracted-asar
+    mkdir -p $out/share/icons/hicolor/512x512/apps
+    cp extracted-asar/icon.png $out/share/icons/hicolor/512x512/apps/antigravity-hub.png
+
+    # Make the wrapper execution script
+    makeWrapper ${electron}/bin/electron $out/bin/antigravity-hub \
+      --add-flags "$out/share/antigravity-hub/resources/app.asar" \
+      --set CODEIUM_LANGUAGE_SERVER_BIN "$out/share/antigravity-hub/resources/bin/language_server" \
+      --inherit-argv0 \
+      "''${gappsWrapperArgs[@]}"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Google Antigravity Hub - Agentic Desktop Application";
+    homepage = "https://antigravity.google";
+    license = lib.licenses.unfree;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    maintainers = [ lib.maintainers.codebam ];
+  };
+}
