From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightcraft: init at 0.13.0
Date: Wed, 07 Oct 2026 17:14:45 +0000
Message-ID: <571423.patch.be82f8ac7803@nixpkgs.nixlore.dev>
In-Reply-To: <571423@nixpkgs.nixlore.dev>
References: <571423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571423/commits/be82f8ac78038a956136a9c2c9cd6a9f04997817
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightcraft/package.nix | 151 +++++++++++++++++++++++++
 1 file changed, 151 insertions(+)
 create mode 100644 pkgs/by-name/li/lightcraft/package.nix

diff --git a/pkgs/by-name/li/lightcraft/package.nix b/pkgs/by-name/li/lightcraft/package.nix
new file mode 100644
index 000000000000..4b0784dde1c2
--- /dev/null
+++ b/pkgs/by-name/li/lightcraft/package.nix
@@ -0,0 +1,151 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  rustc,
+  versionCheckHook,
+  fetchFromGitHub,
+  pkg-config,
+  patchelf,
+  copyDesktopItems,
+  makeDesktopItem,
+  vulkan-loader,
+  libxkbcommon,
+  libx11,
+  libxcb,
+  libxcursor,
+  libxi,
+  libxrandr,
+  wayland,
+  dbus,
+  craft-fonts,
+
+  nix-update-script,
+}:
+
+let
+  runtimeDeps = [
+    libxkbcommon
+    libx11
+    libxcb
+    libxcursor
+    libxi
+    wayland
+    vulkan-loader
+    libxrandr
+    dbus
+  ];
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "lightcraft";
+  version = "0.13.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  env = {
+    CRAFT_FONTS_DIR = "${craft-fonts}";
+    CRAFT_FONTS_REQUIRED = "1";
+  };
+
+  src = fetchFromGitHub {
+    owner = "storytold";
+    repo = "lightcraft";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Na19eHTWkBZKjaRhU6V2RNnNExaxCuWrIIp4F9VwhUg=";
+  };
+
+  cargoHash = "sha256-9gOmTjzqwwMdXFxBOgihSDtc0ywmZNvBzrVTRIaF2lQ=";
+
+  cargoBuildFlags = [
+    "--package=lightcraft"
+    "--package=lightcraft-cli"
+  ];
+
+  # The `lightcraft` crate runs live GPU tests; software rendering in CI is too slow.
+  cargoTestFlags = [
+    "--package=lightcraft-cli"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    patchelf
+    copyDesktopItems
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "ai.storyteller.lightcraft";
+      desktopName = "LightCraft";
+      genericName = "Photo Library and Raw Developer";
+      comment = "Organise photos and develop raw files, non-destructively";
+      exec = "lightcraft %F";
+      icon = "ai.storyteller.lightcraft";
+      terminal = false;
+      startupWMClass = "ai.storyteller.lightcraft";
+      keywords = [
+        "photo"
+        "raw"
+        "camera"
+        "library"
+        "develop"
+      ];
+      mimeTypes = [
+        "image/heic"
+        "image/heif"
+        "image/jpeg"
+        "image/png"
+        "image/tiff"
+        "image/webp"
+        "image/x-adobe-dng"
+        "image/x-canon-cr2"
+        "image/x-canon-cr3"
+        "image/x-fuji-raf"
+        "image/x-nikon-nef"
+        "image/x-olympus-orf"
+        "image/x-panasonic-rw"
+        "image/x-panasonic-rw2"
+        "image/x-pentax-pef"
+        "image/x-sony-arw"
+      ];
+      categories = [
+        "Graphics"
+        "2DGraphics"
+        "RasterGraphics"
+        "Photography"
+      ];
+    })
+  ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    mkdir -p $out/share/icons
+    cp -R assets/app-icon/hicolor $out/share/icons/
+  '';
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf --add-rpath ${lib.makeLibraryPath runtimeDeps} $out/bin/lightcraft
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Photo library and raw development, a native Lightroom-style editor";
+    homepage = "https://github.com/storytold/lightcraft";
+    changelog = "https://github.com/storytold/lightcraft/releases/tag/v${finalAttrs.version}";
+    license =
+      with lib.licenses;
+      AND [
+        (OR [
+          mit
+          asl20
+        ])
+        ofl
+      ];
+    maintainers = with lib.maintainers; [ cleboost ];
+    mainProgram = "lightcraft";
+    platforms = rustc.meta.platforms;
+  };
+})
