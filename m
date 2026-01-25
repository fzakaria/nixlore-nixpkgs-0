From: "Renna Z." <is@renna.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openscreen: init at 1.1.0 Free, open-source alternative to Screen Studio (sort of) Homepage: https://openscreen.vercel.app
Date: Sun, 25 Jan 2026 13:12:29 +0000
Message-ID: <483633.patch.5b2d48f1a1c9@nixpkgs.nixlore.dev>
In-Reply-To: <483633@nixpkgs.nixlore.dev>
References: <483633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483633/commits/5b2d48f1a1c97b5249806f8c9934f5f666004eba
X-GitHub-Login: Renna42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openscreen/electron-avoid-phantomjs.patch |  10 ++
 pkgs/by-name/op/openscreen/package.nix        | 125 ++++++++++++++++++
 2 files changed, 135 insertions(+)
 create mode 100644 pkgs/by-name/op/openscreen/electron-avoid-phantomjs.patch
 create mode 100644 pkgs/by-name/op/openscreen/package.nix

diff --git a/pkgs/by-name/op/openscreen/electron-avoid-phantomjs.patch b/pkgs/by-name/op/openscreen/electron-avoid-phantomjs.patch
new file mode 100644
index 000000000000..bf93a7887a68
--- /dev/null
+++ b/pkgs/by-name/op/openscreen/electron-avoid-phantomjs.patch
@@ -0,0 +1,10 @@
+--- a/package.json
++++ b/package.json
+@@ -63,7 +63,6 @@
+     "autoprefixer": "^10.4.21",
+     "electron": "^39.2.7",
+     "electron-builder": "^24.13.3",
+-    "electron-icon-builder": "^2.0.1",
+     "electron-rebuild": "^3.2.9",
+     "eslint": "^8.57.0",
+     "eslint-plugin-react-hooks": "^4.6.0",
\ No newline at end of file
diff --git a/pkgs/by-name/op/openscreen/package.nix b/pkgs/by-name/op/openscreen/package.nix
new file mode 100644
index 000000000000..39a230c14360
--- /dev/null
+++ b/pkgs/by-name/op/openscreen/package.nix
@@ -0,0 +1,125 @@
+{
+  lib,
+  stdenv,
+  buildNpmPackage,
+  fetchFromGitHub,
+  copyDesktopItems,
+  makeWrapper,
+  makeDesktopItem,
+  electron_39,
+  nodejs_22,
+  nix-update-script,
+
+  nodejs ? nodejs_22,
+  electron ? electron_39,
+}:
+buildNpmPackage (finalAttrs: {
+  inherit nodejs;
+
+  pname = "openscreen";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "siddharthvaddem";
+    repo = "openscreen";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eneZ/2oCjIimlqGpwKGdxiPPsDTdaBOHpTUfWOQSD54=";
+  };
+
+  npmDepsHash = "sha256-TNUbF0YVpAGZFGYf3cgM2oTrSGTo6tTvckqLrvdiE6g=";
+
+  npmRebuildFlags = [ "--ignore-scripts" ]; # Prevent running `node-gyp build`
+
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+
+  patches = [
+    # Avoid downloading `phantomjs` within the build sandbox
+    # by completely removing `electron-icon-builder`
+    ./electron-avoid-phantomjs.patch
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    npm exec tsc
+    npm exec vite build
+
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # electronDist needs to be modifiable on Darwin
+      cp -r ${electron.dist} electron-dist
+      chmod -R u+w electron-dist
+      # Disable code signing during build on macOS.
+      # https://github.com/electron-userland/electron-builder/blob/fa6fc16/docs/code-signing.md#how-to-disable-code-signing-during-the-build-process-on-macos
+      export CSC_IDENTITY_AUTO_DISCOVERY=false
+    ''}
+    ${lib.optionalString stdenv.hostPlatform.isLinux ''
+      ln -s ${electron.dist} electron-dist
+    ''}
+
+    npm exec electron-builder -- \
+      --dir \
+      -c.electronDist=electron-dist \
+      -c.electronVersion=${electron.version}
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    ${lib.optionalString stdenv.hostPlatform.isLinux ''
+      mkdir -p $out/share/openscreen
+      cp -r release/*/*-unpacked/{locales,resources{,.pak}} $out/share/openscreen
+
+      makeWrapper ${lib.getExe electron} $out/bin/openscreen \
+          --add-flags $out/share/openscreen/resources/app.asar \
+          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+          --set-default ELECTRON_IS_DEV 0 \
+          --inherit-argv0
+
+      install -Dm644 icons/icons/png/512x512.png $out/share/icons/hicolor/512x512/apps/openscreen.png
+    ''}
+
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p $out/Applications
+      cp -R release/*/mac*/Openscreen.app $out/Applications/
+      makeWrapper $out/Applications/Openscreen.app/Contents/MacOS/Openscreen $out/bin/openscreen
+    ''}
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "openscreen";
+      desktopName = "OpenScreen";
+      comment = finalAttrs.meta.description;
+      icon = "openscreen";
+      exec = "openscreen %u";
+      categories = [
+        "AudioVideo"
+        "Video"
+        "Utility"
+      ];
+      terminal = false;
+    })
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Free, open-source alternative to Screen Studio (sort of)";
+    homepage = "https://openscreen.vercel.app";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      Renna42
+    ];
+    mainProgram = "openscreen";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
