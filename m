From: "kunkka19xx" <nobita079x@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lookapp: add aarch64-darwin
Date: Fri, 16 Oct 2026 07:34:06 +0000
Message-ID: <574744.patch.5ea87d325a86@nixpkgs.nixlore.dev>
In-Reply-To: <574744@nixpkgs.nixlore.dev>
References: <574744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574744/commits/5ea87d325a86240bb06f47e4cad9eadfdf33f6b3
X-GitHub-Login: kunkka19xx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lookapp/package.nix | 190 ++++++++++++++++++----------
 1 file changed, 120 insertions(+), 70 deletions(-)

diff --git a/pkgs/by-name/lo/lookapp/package.nix b/pkgs/by-name/lo/lookapp/package.nix
index 3102a55d1fdc..654e17fc8447 100644
--- a/pkgs/by-name/lo/lookapp/package.nix
+++ b/pkgs/by-name/lo/lookapp/package.nix
@@ -1,7 +1,11 @@
 {
   lib,
+  stdenv,
+  stdenvNoCC,
   rustPlatform,
   fetchFromGitHub,
+  fetchurl,
+  unzip,
   nix-update-script,
   pkg-config,
   makeBinaryWrapper,
@@ -23,6 +27,21 @@
 }:
 
 let
+  version = "0.7.5";
+
+  meta = {
+    description = "Keyboard-first, local-first desktop launcher";
+    homepage = "https://github.com/kunkka19xx/look";
+    changelog = "https://github.com/kunkka19xx/look/releases/tag/v${version}";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "lookapp";
+
+    maintainers = [
+      lib.maintainers.Teamofeyy
+      lib.maintainers.kunkka19xx
+    ];
+  };
+
   # Opened at runtime, never linked: wgpu loads the Vulkan loader and GL,
   # gpui's Wayland and X11 clients load the rest. An rpath keeps them out of
   # the environment of every app Look launches.
@@ -33,83 +52,114 @@ let
     libxkbcommon
     libxcb
   ];
-in
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "lookapp";
-  version = "0.7.5";
 
-  __structuredAttrs = true;
+  linux = rustPlatform.buildRustPackage (finalAttrs: {
+    pname = "lookapp";
+    inherit version;
 
-  src = fetchFromGitHub {
-    owner = "kunkka19xx";
-    repo = "look";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-5qQAsNjgBkmhFgdNh40TLBWOcywu4wnE0cE4t2XFbQQ=";
-  };
+    __structuredAttrs = true;
 
-  cargoRoot = "apps/linows";
-  buildAndTestSubdir = "apps/linows/gpui";
+    src = fetchFromGitHub {
+      owner = "kunkka19xx";
+      repo = "look";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-5qQAsNjgBkmhFgdNh40TLBWOcywu4wnE0cE4t2XFbQQ=";
+    };
 
-  cargoHash = "sha256-HjbaMHNkbCJNNT7HTBt/Wxv8HP1kb92HwPcb82PSq7U=";
+    cargoRoot = "apps/linows";
+    buildAndTestSubdir = "apps/linows/gpui";
 
-  # The workspace version lags the tag; a release takes it from here.
-  env.LOOK_VERSION = finalAttrs.version;
+    cargoHash = "sha256-HjbaMHNkbCJNNT7HTBt/Wxv8HP1kb92HwPcb82PSq7U=";
 
-  nativeBuildInputs = [
-    pkg-config
-    makeBinaryWrapper
-  ];
+    # The workspace version lags the tag; a release takes it from here.
+    env.LOOK_VERSION = finalAttrs.version;
 
-  buildInputs = [
-    libxkbcommon
-    libxcb
-    libxau
-    libxdmcp
-    alsa-lib
-    fontconfig
-    freetype
-    sqlite
-  ];
+    nativeBuildInputs = [
+      pkg-config
+      makeBinaryWrapper
+    ];
+
+    buildInputs = [
+      libxkbcommon
+      libxcb
+      libxau
+      libxdmcp
+      alsa-lib
+      fontconfig
+      freetype
+      sqlite
+    ];
 
-  postInstall = ''
-    install -Dm644 $src/packaging/linux/lookapp.desktop \
-      -t $out/share/applications
-    for size in 32 64 128; do
-      install -Dm644 $src/apps/linows/icons/''${size}x''${size}.png \
-        $out/share/icons/hicolor/''${size}x''${size}/apps/lookapp.png
-    done
-    install -Dm644 $src/apps/linows/icons/128x128@2x.png \
-      $out/share/icons/hicolor/256x256/apps/lookapp.png
-  '';
-
-  postFixup = ''
-    patchelf --add-rpath ${lib.makeLibraryPath runtimeLibs} $out/bin/lookapp
-    wrapProgram $out/bin/lookapp \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          xdg-utils
-          fontconfig
-          curl
-          procps
-          # gdbus backs the Wayland hotkey registration.
-          glib
-        ]
-      }
-  '';
-
-  passthru.updateScript = nix-update-script { };
+    postInstall = ''
+      install -Dm644 $src/packaging/linux/lookapp.desktop \
+        -t $out/share/applications
+      for size in 32 64 128; do
+        install -Dm644 $src/apps/linows/icons/''${size}x''${size}.png \
+          $out/share/icons/hicolor/''${size}x''${size}/apps/lookapp.png
+      done
+      install -Dm644 $src/apps/linows/icons/128x128@2x.png \
+        $out/share/icons/hicolor/256x256/apps/lookapp.png
+    '';
 
-  meta = {
-    description = "Keyboard-first, local-first desktop launcher";
-    homepage = "https://github.com/kunkka19xx/look";
-    changelog = "https://github.com/kunkka19xx/look/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    mainProgram = "lookapp";
+    postFixup = ''
+      patchelf --add-rpath ${lib.makeLibraryPath runtimeLibs} $out/bin/lookapp
+      wrapProgram $out/bin/lookapp \
+        --prefix PATH : ${
+          lib.makeBinPath [
+            xdg-utils
+            fontconfig
+            curl
+            procps
+            # gdbus backs the Wayland hotkey registration.
+            glib
+          ]
+        }
+    '';
 
-    maintainers = [
-      lib.maintainers.Teamofeyy
-      lib.maintainers.kunkka19xx
-    ];
-  };
-})
+    passthru.updateScript = nix-update-script { };
+
+    meta = meta // {
+      platforms = lib.platforms.linux;
+    };
+  });
+
+  # apps/macos is an Xcode target, so there is no source build to offer. The
+  # release zip is also the only build carrying the Developer ID signature and
+  # the notarization ticket, which macOS keys the Accessibility grant to.
+  darwin = stdenvNoCC.mkDerivation (finalAttrs: {
+    pname = "lookapp";
+    inherit version;
+
+    __structuredAttrs = true;
+
+    src = fetchurl {
+      url = "https://github.com/kunkka19xx/look/releases/download/v${finalAttrs.version}/Look-${finalAttrs.version}-macOS.zip";
+      hash = "sha256-IQOPEYVAaCvUodtKShW0CyteRTRXMxc3tEB7YcusAD0=";
+    };
+
+    nativeBuildInputs = [ unzip ];
+
+    # The zip holds Look.app at the top level and nothing beside it.
+    sourceRoot = ".";
+
+    # Signed and notarized: rewriting anything inside the bundle breaks the seal.
+    dontFixup = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/Applications $out/bin
+      cp -R Look.app $out/Applications/
+      # Started through the link, the app hands off to the bundle it lives in.
+      ln -s $out/Applications/Look.app/Contents/MacOS/Look $out/bin/lookapp
+
+      runHook postInstall
+    '';
+
+    meta = meta // {
+      platforms = [ "aarch64-darwin" ];
+      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    };
+  });
+in
+if stdenv.hostPlatform.isDarwin then darwin else linux
