From: "ad030" <68517956+ad030@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zennotes: init at 2.2.0
Date: Fri, 12 Jun 2026 01:14:48 +0000
Message-ID: <530901.patch.cb5b8a6e98d3@nixpkgs.nixlore.dev>
In-Reply-To: <530901@nixpkgs.nixlore.dev>
References: <530901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530901/commits/cb5b8a6e98d315ddaa95bee3c048997c9ad14e7a
X-GitHub-Login: ad030
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zennotes/package.nix | 129 +++++++++++++++++++++++++++
 1 file changed, 129 insertions(+)
 create mode 100644 pkgs/by-name/ze/zennotes/package.nix

diff --git a/pkgs/by-name/ze/zennotes/package.nix b/pkgs/by-name/ze/zennotes/package.nix
new file mode 100644
index 000000000000..6ca7a0099d82
--- /dev/null
+++ b/pkgs/by-name/ze/zennotes/package.nix
@@ -0,0 +1,129 @@
+# https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/sp/sparkle/package.nix used as a base
+
+{
+  lib,
+  stdenv,
+
+  fetchFromGitHub,
+
+  nodejs,
+  electron_41,
+  fetchNpmDeps,
+  npmHooks,
+
+  makeWrapper,
+  makeDesktopItem,
+  copyDesktopItems,
+
+  nix-update-script,
+}:
+let
+  pname = "zennotes";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "ZenNotes";
+    repo = "zennotes";
+    tag = "v${version}";
+    hash = "sha256-ipS/G0rcMciMQSLvhIcjlChg9BdpRKabGwuvm7ldKAc=";
+  };
+
+  npmDeps = fetchNpmDeps {
+    inherit src pname version;
+    hash = "sha256-9YO5YfCmAENVsfOz5jClWRtQwIS5du6wz35P3FELsWM=";
+  };
+
+  electron = electron_41;
+in
+stdenv.mkDerivation (finalAttrs: {
+  inherit
+    src
+    pname
+    version
+    npmDeps
+    ;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  env = {
+    ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
+  };
+
+  buildPhase = ''
+    runHook preBuild
+    pushd apps/desktop
+
+    npm exec electron-vite -- build
+    npm exec electron-builder -- \
+      --dir \
+      -c.electronDist=${electron.dist} \
+      -c.electronVersion=${electron.version}
+
+    popd
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/zennotes
+    cp -r dist/*-unpacked/{locales,resources{,.pak}} $out/lib/zennotes/
+
+    install -D apps/desktop/build/icon.png $out/share/icons/hicolor/512x512/apps/zennotes.png
+
+    # electron app
+    makeWrapper '${lib.getExe electron}' $out/bin/zennotes \
+      --add-flags $out/lib/zennotes/resources/app.asar \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
+      --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
+      --set-default ELECTRON_IS_DEV 0 \
+      --inherit-argv0
+
+    # cli tool
+    makeWrapper '${lib.getExe nodejs}' $out/bin/zen \
+      --add-flags $out/lib/zennotes/resources/cli.js
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "zennotes";
+      desktopName = "ZenNotes";
+      exec = "zennotes %U";
+      terminal = false;
+
+      type = "Application";
+      icon = "zennotes";
+      startupWMClass = "ZenNotes";
+      comment = "ZenNotes desktop shell";
+
+      categories = [ "Office" ];
+      mimeTypes = [
+        "text/markdown"
+        "x-scheme-handler/zennotes"
+      ];
+
+    })
+  ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
+
+  meta = {
+    description = "Keyboard-based Markdown notes app";
+    homepage = "https://zennotes.org/";
+    license = lib.licenses.mit;
+    mainProgram = "zennotes";
+    changelog = "https://github.com/ZenNotes/zennotes/releases/tag/v${version}";
+    maintainers = with lib.maintainers; [ ad030 ];
+    platforms = lib.platforms.linux;
+  };
+})
