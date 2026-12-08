From: "pwnwriter" <hi@pwnwriter.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] capy: init at 0.11.0
Date: Tue, 08 Dec 2026 03:34:31 +0000
Message-ID: <599057.patch.db3e533ec222@nixpkgs.nixlore.dev>
In-Reply-To: <599057@nixpkgs.nixlore.dev>
References: <599057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599057/commits/db3e533ec2228889bc4d9a1bba2859465d39324e
X-GitHub-Login: pwnwriter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/capy/package.nix | 182 +++++++++++++++++++++++++++++++
 1 file changed, 182 insertions(+)
 create mode 100644 pkgs/by-name/ca/capy/package.nix

diff --git a/pkgs/by-name/ca/capy/package.nix b/pkgs/by-name/ca/capy/package.nix
new file mode 100644
index 000000000000..94465c43f1ba
--- /dev/null
+++ b/pkgs/by-name/ca/capy/package.nix
@@ -0,0 +1,182 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  copyDesktopItems,
+  makeDesktopItem,
+  makeWrapper,
+  undmg,
+  alsa-lib,
+  at-spi2-atk,
+  at-spi2-core,
+  atk,
+  cairo,
+  cups,
+  dbus,
+  expat,
+  glib,
+  gtk3,
+  libgbm,
+  libGL,
+  libpulseaudio,
+  libx11,
+  libxcb,
+  libxcomposite,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxkbcommon,
+  libxrandr,
+  nspr,
+  nss,
+  pango,
+  pipewire,
+  systemdLibs,
+  wayland,
+}:
+
+let
+  pname = "capy";
+  version = "0.11.0";
+
+  sources = {
+    x86_64-linux = fetchurl {
+      url = "https://downloads.capy.ai/stable/capy-${version}-x64.tar.gz";
+      hash = "sha256-iu94p3qRnA+9bLdfom3GPBTI13eFtRD97ntRD+RtlWI=";
+    };
+    aarch64-linux = fetchurl {
+      url = "https://downloads.capy.ai/stable/capy-${version}-arm64.tar.gz";
+      hash = "sha256-pVH0/3jNG6Ay/UhYwW9cdiRcvYNmQXcohfQJ2yejvac=";
+    };
+    aarch64-darwin = fetchurl {
+      url = "https://downloads.capy.ai/stable/Capy-${version}-arm64.dmg";
+      hash = "sha256-gqdWOF2CJnXus+JF/2n1XS4mQTrGP3HViTbXRiSmp14=";
+    };
+  };
+
+  src =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "capy: unsupported system ${stdenv.hostPlatform.system}");
+
+  meta = {
+    description = "Desktop client for Capy, a platform for running AI coding agents in the cloud";
+    homepage = "https://capy.ai";
+    downloadPage = "https://capy.ai/download";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ pwnwriter ];
+    platforms = builtins.attrNames sources;
+    mainProgram = "capy";
+  };
+
+  linux = stdenv.mkDerivation (finalAttrs: {
+    inherit
+      pname
+      version
+      src
+      meta
+      ;
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    nativeBuildInputs = [
+      autoPatchelfHook
+      copyDesktopItems
+      makeWrapper
+    ];
+
+    buildInputs = [
+      alsa-lib
+      at-spi2-atk
+      at-spi2-core
+      atk
+      cairo
+      cups
+      dbus
+      expat
+      glib
+      gtk3
+      libgbm
+      libpulseaudio
+      libx11
+      libxcb
+      libxcomposite
+      libxdamage
+      libxext
+      libxfixes
+      libxkbcommon
+      libxrandr
+      nspr
+      nss
+      pango
+      (lib.getLib stdenv.cc.cc)
+    ];
+
+    runtimeDependencies = [
+      # Avoids "Zygote could not fork"
+      systemdLibs
+      libGL
+      libpulseaudio
+      pipewire
+      wayland
+    ];
+
+    desktopItems = [
+      (makeDesktopItem {
+        name = "capy";
+        desktopName = "Capy";
+        comment = finalAttrs.meta.description;
+        exec = "capy %U";
+        icon = "capy";
+        categories = [ "Development" ];
+        startupWMClass = "Capy";
+        mimeTypes = [ "x-scheme-handler/capy" ];
+      })
+    ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/{bin,share/capy,share/icons/hicolor/512x512/apps}
+      cp -r . $out/share/capy
+      install -Dm644 resources/icon.png $out/share/icons/hicolor/512x512/apps/capy.png
+
+      makeWrapper $out/share/capy/capy $out/bin/capy \
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+
+      runHook postInstall
+    '';
+  });
+
+  darwin = stdenv.mkDerivation {
+    inherit
+      pname
+      version
+      src
+      meta
+      ;
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    nativeBuildInputs = [
+      undmg
+      makeWrapper
+    ];
+
+    sourceRoot = ".";
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/{Applications,bin}
+      cp -r Capy.app $out/Applications/
+      makeWrapper $out/Applications/Capy.app/Contents/MacOS/Capy $out/bin/capy
+
+      runHook postInstall
+    '';
+  };
+in
+if stdenv.hostPlatform.isDarwin then darwin else linux
