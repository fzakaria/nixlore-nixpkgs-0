From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texturecraft: init at 0.6.1
Date: Sun, 01 Nov 2026 19:58:50 +0000
Message-ID: <581902.patch.f926d0dd25a1@nixpkgs.nixlore.dev>
In-Reply-To: <581902@nixpkgs.nixlore.dev>
References: <581902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581902/commits/f926d0dd25a11c733092ec555cdbfbd3b36e046a
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/texturecraft/package.nix | 106 +++++++++++++++++++++++
 1 file changed, 106 insertions(+)
 create mode 100644 pkgs/by-name/te/texturecraft/package.nix

diff --git a/pkgs/by-name/te/texturecraft/package.nix b/pkgs/by-name/te/texturecraft/package.nix
new file mode 100644
index 000000000000..1ae0e9038169
--- /dev/null
+++ b/pkgs/by-name/te/texturecraft/package.nix
@@ -0,0 +1,106 @@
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
+  pname = "texturecraft";
+  version = "0.6.1";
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
+    repo = "texturecraft";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XuT3TLSGO4DvChp4NB71pKdpJbul9W6kUhNy752dM1A=";
+  };
+
+  cargoHash = "sha256-wexsot0eXfFZ2BbgZ+BywpxVKcL6e1NPjc9Tnk7iDHY=";
+
+  cargoBuildFlags = [
+    "--package=texturecraft"
+    "--package=texturecraft-cli"
+  ];
+
+  # The `texturecraft` crate runs live GPU tests; software rendering in CI is too slow.
+  cargoTestFlags = [
+    "--package=texturecraft-cli"
+  ];
+
+  # texturecraft-automation tests talk to loopback TCP control channels.
+  __darwinAllowLocalNetworking = true;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm644 packaging/linux/ai.storyteller.texturecraft.desktop \
+      $out/share/applications/ai.storyteller.texturecraft.desktop
+    install -Dm644 packaging/linux/ai.storyteller.texturecraft.mime.xml \
+      $out/share/mime/packages/ai.storyteller.texturecraft.xml
+    mkdir -p $out/share/icons
+    cp -R assets/app-icon/hicolor $out/share/icons/
+  '';
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf --add-rpath ${lib.makeLibraryPath runtimeDeps} $out/bin/texturecraft
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Open-source 3D texture painting workflow for PBR materials on meshes";
+    homepage = "https://github.com/storytold/texturecraft";
+    changelog = "https://github.com/storytold/texturecraft/releases/tag/${finalAttrs.src.tag}";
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
+    mainProgram = "texturecraft";
+  };
+})
