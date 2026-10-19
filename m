From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] figcraft: init at 0.20.0
Date: Mon, 19 Oct 2026 20:40:56 +0000
Message-ID: <576112.patch.1536e3332feb@nixpkgs.nixlore.dev>
In-Reply-To: <576112@nixpkgs.nixlore.dev>
References: <576112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576112/commits/1536e3332feb975447689a3a477147d7b2173a8e
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/figcraft/package.nix | 109 +++++++++++++++++++++++++++
 1 file changed, 109 insertions(+)
 create mode 100644 pkgs/by-name/fi/figcraft/package.nix

diff --git a/pkgs/by-name/fi/figcraft/package.nix b/pkgs/by-name/fi/figcraft/package.nix
new file mode 100644
index 000000000000..9c0b139eeecc
--- /dev/null
+++ b/pkgs/by-name/fi/figcraft/package.nix
@@ -0,0 +1,109 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  versionCheckHook,
+  fetchFromGitHub,
+  pkg-config,
+  vulkan-loader,
+  libxkbcommon,
+  libx11,
+  libxcb,
+  libxcursor,
+  libxi,
+  wayland,
+  dbus,
+  craft-fonts,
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
+    wayland
+    vulkan-loader
+    dbus
+  ];
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "figcraft";
+  version = "0.20.0";
+
+  __structuredAttrs = true;
+
+  env = {
+    CRAFT_FONTS_DIR = craft-fonts;
+    CRAFT_FONTS_REQUIRED = "1";
+  };
+
+  src = fetchFromGitHub {
+    owner = "storytold";
+    repo = "figcraft";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vcvNrNpdFQax5gHxdKYmHoQA6qP/t3+eSxmdXcJI41A=";
+  };
+
+  cargoHash = "sha256-rFFe6BVyX3Hks53i1uLtU9gfnrGGB+b0Bd8//Hu5kfc=";
+
+  # [[patch.unused]] egui fork entries in Cargo.toml break cargo --offline in the sandbox.
+  postPatch = ''
+    sed -i -E '/^(egui_demo_lib|egui_inspection|egui_system_font_provider|egui_kittest) = /d' Cargo.toml
+
+    # Until https://github.com/storytold/craft-libs/issues/492: startup update UI does not work on NixOS.
+    substituteInPlace apps/figcraft/src/main.rs \
+      --replace-fail 'fig.set_startup_update_check(true);' 'fig.set_startup_update_check(false);'
+  '';
+
+  cargoBuildFlags = [
+    "--package=figcraft"
+    "--package=figcraft-cli"
+  ];
+
+  # The `figcraft` crate runs live GPU tests; software rendering in CI is too slow.
+  cargoTestFlags = [
+    "--package=figcraft-cli"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm644 packaging/linux/ai.storyteller.figcraft.desktop \
+      $out/share/applications/ai.storyteller.figcraft.desktop
+    install -Dm644 packaging/linux/ai.storyteller.figcraft.mime.xml $out/share/mime/packages/ai.storyteller.figcraft.xml
+    mkdir -p $out/share/icons
+    cp -R assets/app-icon/hicolor $out/share/icons/
+  '';
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf --add-rpath ${lib.makeLibraryPath runtimeDeps} $out/bin/figcraft
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Interface design and prototyping, a native Figma-style editor";
+    homepage = "https://github.com/storytold/figcraft";
+    changelog = "https://github.com/storytold/figcraft/releases/tag/${finalAttrs.src.tag}";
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
+    mainProgram = "figcraft";
+  };
+})
