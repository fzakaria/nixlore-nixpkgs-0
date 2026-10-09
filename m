From: "sophronesis" <oleksandr.buzynnyi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deckcraft: init at 0.6.1
Date: Fri, 09 Oct 2026 13:11:10 +0000
Message-ID: <572122.patch.282dbb65177f@nixpkgs.nixlore.dev>
In-Reply-To: <572122@nixpkgs.nixlore.dev>
References: <572122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572122/commits/282dbb65177ffbf71a8dac13bd7ea56b739c4f4c
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/de/deckcraft/package.nix | 129 ++++++++++++++++++++++++++
 1 file changed, 129 insertions(+)
 create mode 100644 pkgs/by-name/de/deckcraft/package.nix

diff --git a/pkgs/by-name/de/deckcraft/package.nix b/pkgs/by-name/de/deckcraft/package.nix
new file mode 100644
index 000000000000..9b8edaadb5b6
--- /dev/null
+++ b/pkgs/by-name/de/deckcraft/package.nix
@@ -0,0 +1,129 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  rustc,
+  fetchFromGitHub,
+  pkg-config,
+  patchelf,
+  copyDesktopItems,
+  makeDesktopItem,
+  versionCheckHook,
+  alsa-lib,
+  vulkan-loader,
+  libxkbcommon,
+  libx11,
+  libxcb,
+  libxcursor,
+  libxi,
+  libxrandr,
+  wayland,
+  dbus,
+  nix-update-script,
+}:
+
+let
+  # Loaded with dlopen by winit, wgpu and rfd (libdbus, for the file dialogs).
+  runtimeDeps = [
+    libxkbcommon
+    libx11
+    libxcb
+    libxcursor
+    libxi
+    libxrandr
+    wayland
+    vulkan-loader
+    dbus
+  ];
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "deckcraft";
+  version = "0.6.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "storytold";
+    repo = "deckcraft";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-c6uNNn58NsSeAoa87AU2bIMhCWmgPk/HoJ11IRhU4HU=";
+  };
+
+  cargoHash = "sha256-z6QdxDIyLjr8Es08bpQEUxirK48PqBVIjjKPGHgZFXE=";
+
+  cargoBuildFlags = [
+    "--package=deckcraft"
+    "--package=deckcraft-cli"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    patchelf
+    copyDesktopItems
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "ai.storyteller.deckcraft";
+      desktopName = "DeckCraft";
+      genericName = "Presentation";
+      comment = "Create and present slide decks";
+      exec = "deckcraft %F";
+      tryExec = "deckcraft";
+      icon = "ai.storyteller.deckcraft";
+      terminal = false;
+      startupNotify = true;
+      startupWMClass = "ai.storyteller.deckcraft";
+      categories = [
+        "Office"
+        "Presentation"
+      ];
+      keywords = [
+        "presentation"
+        "slides"
+        "slide show"
+        "deck"
+        "pptx"
+        "keynote"
+        "powerpoint"
+      ];
+      mimeTypes = [
+        "application/x-deckcraft"
+        "application/vnd.openxmlformats-officedocument.presentationml.presentation"
+        "application/vnd.openxmlformats-officedocument.presentationml.template"
+        "application/vnd.openxmlformats-officedocument.presentationml.slideshow"
+      ];
+    })
+  ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm644 packaging/linux/ai.storyteller.deckcraft.mime.xml $out/share/mime/packages/ai.storyteller.deckcraft.xml
+    mkdir -p $out/share/icons
+    cp -R assets/app-icon/hicolor $out/share/icons/
+  '';
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf --add-rpath ${lib.makeLibraryPath runtimeDeps} $out/bin/deckcraft
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Presentation app with PPTX support";
+    homepage = "https://github.com/storytold/deckcraft";
+    changelog = "https://github.com/storytold/deckcraft/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.OR [
+      lib.licenses.mit
+      lib.licenses.asl20
+    ];
+    maintainers = with lib.maintainers; [ sophronesis ];
+    mainProgram = "deckcraft";
+    platforms = rustc.meta.platforms;
+  };
+})
