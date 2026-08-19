From: "paige" <paigely@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] impactor: init at 2.7.1
Date: Wed, 19 Aug 2026 00:56:13 +0000
Message-ID: <554137.patch.3985e16267ec@nixpkgs.nixlore.dev>
In-Reply-To: <554137@nixpkgs.nixlore.dev>
References: <554137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554137/commits/3985e16267ec1000bc537afa41a78182b1216c4a
X-GitHub-Login: ssalggnikool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Elissa Artoria Pendragon <git@elissa.moe>
---
 pkgs/by-name/im/impactor/package.nix | 105 +++++++++++++++++++++++++++
 1 file changed, 105 insertions(+)
 create mode 100644 pkgs/by-name/im/impactor/package.nix

diff --git a/pkgs/by-name/im/impactor/package.nix b/pkgs/by-name/im/impactor/package.nix
new file mode 100644
index 000000000000..211beb32f291
--- /dev/null
+++ b/pkgs/by-name/im/impactor/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  stdenv,
+  pkg-config,
+  gtk3,
+  libayatana-appindicator,
+  libappindicator,
+  glib,
+  autoPatchelfHook,
+}:
+let
+  cargoFlags = [
+    "--bin"
+    "plumeimpactor"
+  ];
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "impactor";
+  version = "2.7.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "claration";
+    repo = "Impactor";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GMMtzbnFue+Qk5wvoJWL6xu4vTG06uuARli7Y2ua1Ms=";
+  };
+
+  cargoHash = "sha256-sQbpob8ZXDJMSEI+/6juAj1Uhey7CGAP3Fb8EJr/VU8=";
+  doCheck = true;
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    pkg-config
+    autoPatchelfHook
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    glib
+    libappindicator
+    libayatana-appindicator
+    gtk3
+  ];
+
+  runtimeDependencies = lib.optionals stdenv.hostPlatform.isLinux [
+    libappindicator
+    libayatana-appindicator
+  ];
+
+  cargoBuildFlags = cargoFlags;
+  cargoTestFlags = cargoFlags;
+
+  installPhase =
+    let
+      packageId = "dev.khcrysalis.PlumeImpactor";
+      targetDir = "target/${stdenv.hostPlatform.rust.rustcTarget}/${finalAttrs.cargoBuildType}/";
+    in
+    lib.concatStringsSep "\n" [
+      "runHook preInstall"
+      (lib.optionalString stdenv.hostPlatform.isDarwin ''
+        mkdir -p dist
+        cp -R package/macos/Impactor.app dist/Impactor.app
+
+        cp ${targetDir}/plumeimpactor dist/Impactor.app/Contents/MacOS/Impactor
+        chmod +x dist/Impactor.app/Contents/MacOS/Impactor
+        strip dist/Impactor.app/Contents/MacOS/Impactor
+
+        /usr/libexec/PlistBuddy -c "Set :CFBundleShortVersionString ${finalAttrs.version}" dist/Impactor.app/Contents/Info.plist
+        /usr/libexec/PlistBuddy -c "Set :CFBundleVersion ${finalAttrs.version}" dist/Impactor.app/Contents/Info.plist
+
+        mkdir -p $out/Applications
+        cp -R dist/Impactor.app $out/Applications/Impactor.app
+      '')
+      (lib.optionalString stdenv.hostPlatform.isLinux ''
+        install -Dm755 ${targetDir}/plumeimpactor $out/bin/plumeimpactor
+
+        install -Dm644 package/linux/${packageId}.desktop $out/share/applications/${packageId}.desktop
+        install -Dm644 package/linux/icons/hicolor/16x16/apps/${packageId}.png $out/share/icons/hicolor/16x16/apps/${packageId}.png
+        install -Dm644 package/linux/icons/hicolor/32x32/apps/${packageId}.png $out/share/icons/hicolor/32x32/apps/${packageId}.png
+        install -Dm644 package/linux/icons/hicolor/48x48/apps/${packageId}.png $out/share/icons/hicolor/48x48/apps/${packageId}.png
+        install -Dm644 package/linux/icons/hicolor/64x64/apps/${packageId}.png $out/share/icons/hicolor/64x64/apps/${packageId}.png
+        install -Dm644 package/linux/icons/hicolor/128x128/apps/${packageId}.png $out/share/icons/hicolor/128x128/apps/${packageId}.png
+        install -Dm644 package/linux/icons/hicolor/256x256/apps/${packageId}.png $out/share/icons/hicolor/256x256/apps/${packageId}.png
+        install -Dm644 package/linux/icons/hicolor/512x512/apps/${packageId}.png $out/share/icons/hicolor/512x512/apps/${packageId}.png
+      '')
+      "runHook postInstall"
+    ];
+
+  meta = {
+    description = "Cross-platform iOS/iPadOS/tvOS sideloading application";
+    homepage = "https://impactor.claration.dev/";
+    downloadPage = "https://impactor.claration.dev/download/";
+    donationPage = "https://github.com/sponsors/claration";
+    mainProgram = "impactor";
+    platforms = with lib.platforms; linux ++ darwin;
+    maintainers = with lib.maintainers; [ paige ];
+    license = with lib.licenses; [
+      mit
+      bsd3
+    ];
+  };
+})
