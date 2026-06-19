From: "Matthew Wilding" <mbwilding@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] github-copilot: init at 1.0.2
Date: Fri, 19 Jun 2026 09:03:13 +0000
Message-ID: <533232.patch.6bea5132c1d0@nixpkgs.nixlore.dev>
In-Reply-To: <533232@nixpkgs.nixlore.dev>
References: <533232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533232/commits/6bea5132c1d0691f03d6cb18f5d429aa4b47235c
X-GitHub-Login: mbwilding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (claude-sonnet-4.6)
---
 pkgs/by-name/gi/github-copilot/package.nix | 100 +++++++++++++++++++++
 1 file changed, 100 insertions(+)
 create mode 100644 pkgs/by-name/gi/github-copilot/package.nix

diff --git a/pkgs/by-name/gi/github-copilot/package.nix b/pkgs/by-name/gi/github-copilot/package.nix
new file mode 100644
index 000000000000..33034104ec7b
--- /dev/null
+++ b/pkgs/by-name/gi/github-copilot/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenv,
+  appimageTools,
+  fetchurl,
+  makeWrapper,
+}:
+
+let
+  pname = "github-copilot";
+  version = "1.0.2";
+
+  sources = {
+    "x86_64-linux" = {
+      url = "https://github.com/github/app/releases/download/v${version}/GitHub-Copilot-linux-x64.AppImage";
+      hash = "sha256-IFUhSwvI/+bBEwf3iFd4+IHOgDCF/+DBmiHME6MrSLU=";
+    };
+    "aarch64-linux" = {
+      url = "https://github.com/github/app/releases/download/v${version}/GitHub-Copilot-linux-arm64.AppImage";
+      hash = "sha256-HgMKs+1Z1HhK/+g2kZjPVrLHPxcfJ5EX6VXrRLOn7F4=";
+    };
+    "aarch64-darwin" = {
+      url = "https://github.com/github/app/releases/download/v${version}/GitHub-Copilot-darwin-arm64.tar.gz";
+      hash = "sha256-KT9uepk3yhKNbLSagFWq967FVfw0mn4r9xWf7M+l9oQ=";
+    };
+    "x86_64-darwin" = {
+      url = "https://github.com/github/app/releases/download/v${version}/GitHub-Copilot-darwin-x64.tar.gz";
+      hash = "sha256-BRyrLJGKOjeGgQ9Cp0NNSR85ugX0bK0NnMGPgYfvulE=";
+    };
+  };
+
+  source =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  src = fetchurl { inherit (source) url hash; };
+
+  appimageContents = appimageTools.extractType2 {
+    inherit pname version src;
+  };
+
+  meta = {
+    description = "GitHub Copilot desktop app";
+    homepage = "https://github.com/github/app";
+    downloadPage = "https://github.com/github/app/releases";
+    license = lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [ mbwilding ];
+    platforms = builtins.attrNames sources;
+    mainProgram = pname;
+  };
+
+  linuxPkg =
+    (appimageTools.wrapType2 {
+      inherit pname version src;
+
+      nativeBuildInputs = [ makeWrapper ];
+
+      extraInstallCommands = ''
+        install -Dm444 "${appimageContents}/GitHub Copilot.desktop" -T $out/share/applications/${pname}.desktop
+        install -Dm444 "${appimageContents}/usr/share/icons/hicolor/128x128/apps/github.png" \
+          -T $out/share/icons/hicolor/128x128/apps/${pname}.png
+
+        substituteInPlace $out/share/applications/${pname}.desktop \
+          --replace-fail 'Exec=github' "Exec=${pname}" \
+          --replace-fail 'Icon=github' "Icon=${pname}"
+
+        wrapProgram $out/bin/${pname} \
+          --set ELECTRON_OZONE_PLATFORM_HINT auto
+      '';
+
+      meta = meta;
+    }).overrideAttrs
+      {
+        strictDeps = true;
+        __structuredAttrs = true;
+      };
+
+  darwinPkg = stdenv.mkDerivation {
+    inherit pname version src;
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    dontBuild = true;
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p "$out/Applications" "$out/bin"
+      cp -r "GitHub Copilot.app" "$out/Applications/GitHub Copilot.app"
+      makeWrapper "$out/Applications/GitHub Copilot.app/Contents/MacOS/github" "$out/bin/${pname}"
+      runHook postInstall
+    '';
+
+    meta = meta;
+  };
+in
+if stdenv.hostPlatform.isLinux then linuxPkg else darwinPkg
