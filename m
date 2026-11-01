From: "Tony Zedginidze" <tony@boringdystopia.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] librecalculator-bin: init at 0.1.0
Date: Sun, 01 Nov 2026 20:48:24 +0000
Message-ID: <581930.patch.0191b9f8a367@nixpkgs.nixlore.dev>
In-Reply-To: <581930@nixpkgs.nixlore.dev>
References: <581930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581930/commits/0191b9f8a3675a09c00749015aad3b18f2259281
X-GitHub-Login: tonyzedginidze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 .../li/librecalculator-bin/package.nix        | 90 +++++++++++++++++++
 1 file changed, 90 insertions(+)
 create mode 100644 pkgs/by-name/li/librecalculator-bin/package.nix

diff --git a/pkgs/by-name/li/librecalculator-bin/package.nix b/pkgs/by-name/li/librecalculator-bin/package.nix
new file mode 100644
index 000000000000..a9d1cd89a86a
--- /dev/null
+++ b/pkgs/by-name/li/librecalculator-bin/package.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  dpkg,
+  wrapGAppsHook3,
+  gtk3,
+  glib,
+  cairo,
+  pango,
+  gdk-pixbuf,
+  dbus,
+  libsoup_3,
+  webkitgtk_4_1,
+  libayatana-appindicator,
+  xdotool,
+  libxkbcommon,
+  libx11,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "librecalculator-bin";
+  version = "0.1.0";
+
+  src = fetchurl {
+    url = "https://github.com/tonyzedginidze/librecalculator/releases/download/v${finalAttrs.version}/Libre.Calculator_${finalAttrs.version}_amd64.deb";
+    sha256 = "f4cebcae62a68de1a0fc062a7d9e2abbb3b14a096ca731ceed79018e27f73d24";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+    glib
+    cairo
+    pango
+    gdk-pixbuf
+    dbus
+    libsoup_3
+    webkitgtk_4_1
+    stdenv.cc.cc.lib
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+    dpkg-deb -x "$src" .
+    runHook postUnpack
+  '';
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out"
+    cp -r usr/bin usr/share "$out/"
+    mv "$out/share/applications/Libre Calculator.desktop" "$out/share/applications/librecalculator.desktop"
+    substituteInPlace "$out/share/applications/librecalculator.desktop" \
+      --replace-fail "Exec=libre-calculator-desktop" "Exec=$out/bin/libre-calculator-desktop"
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          libayatana-appindicator
+          xdotool
+          libxkbcommon
+          libx11
+        ]
+      }"
+    )
+  '';
+
+  meta = {
+    description = "Calculators with worked steps, formulas and visual explanations";
+    homepage = "https://librecalculator.com";
+    changelog = "https://github.com/tonyzedginidze/librecalculator/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [ tonyzedginidze ];
+    mainProgram = "libre-calculator-desktop";
+    platforms = [ "x86_64-linux" ];
+  };
+})
