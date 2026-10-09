From: "Lucas dos Anjos Camelo" <lcamelo200@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] webots: init at R2025a
Date: Fri, 09 Oct 2026 14:54:55 +0000
Message-ID: <572155.patch.d98c512032e2@nixpkgs.nixlore.dev>
In-Reply-To: <572155@nixpkgs.nixlore.dev>
References: <572155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572155/commits/d98c512032e21ad745d4b92bee6062bbc54cd353
X-GitHub-Login: Kyamel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webots/package.nix | 112 +++++++++++++++++++++++++++++
 1 file changed, 112 insertions(+)
 create mode 100644 pkgs/by-name/we/webots/package.nix

diff --git a/pkgs/by-name/we/webots/package.nix b/pkgs/by-name/we/webots/package.nix
new file mode 100644
index 000000000000..6a75108b74a7
--- /dev/null
+++ b/pkgs/by-name/we/webots/package.nix
@@ -0,0 +1,112 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  bash,
+  makeWrapper,
+  alsa-lib,
+  fontconfig,
+  freetype,
+  glib,
+  gtk3,
+  krb5,
+  libGL,
+  libGLU,
+  libx11,
+  libxext,
+  libxi,
+  libxkbcommon,
+  libxcb,
+  libxrender,
+  libxcb-util,
+  libgcrypt,
+  libssh,
+  libxml2_13,
+  libzip,
+  openal,
+  sndio,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "webots";
+  version = "R2025a";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://github.com/cyberbotics/webots/releases/download/${finalAttrs.version}/webots-${finalAttrs.version}-x86-64.tar.bz2";
+    hash = "sha256-xRJ/tCBsV6WuVSPxt/Pai2cLyJJtmuCFleE58ibzjDg=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    alsa-lib
+    fontconfig
+    freetype
+    glib
+    gtk3
+    krb5
+    libGL
+    libGLU
+    libx11
+    libxext
+    libxi
+    libxkbcommon
+    libxcb
+    libxrender
+    libxcb-util
+    libgcrypt
+    libssh
+    libxml2_13
+    libzip
+    openal
+    sndio
+    stdenv.cc.cc.lib
+    zlib
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  # Some bundled libraries reference unavailable legacy Imath and Qt Wayland
+  # dependencies. The tested X11/XWayland functionality does not require them.
+  autoPatchelfIgnoreMissingDeps = [
+    "libImath-2_5.so.25"
+    "libQt6WlShellIntegration.so.6"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/share" "$out/bin"
+    cp -a . "$out/share/webots"
+
+    substituteInPlace "$out/share/webots/webots" \
+      --replace-fail '#!/bin/bash' '#!${lib.getExe bash}'
+
+    makeWrapper "$out/share/webots/webots" "$out/bin/webots" \
+      --set WEBOTS_HOME "$out/share/webots"
+
+    makeWrapper "$out/share/webots/webots-controller" "$out/bin/webots-controller" \
+      --set WEBOTS_HOME "$out/share/webots"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Open-source robot simulator";
+    homepage = "https://cyberbotics.com/";
+    license = lib.licenses.asl20;
+    mainProgram = "webots";
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [ Kyamel ];
+  };
+})
