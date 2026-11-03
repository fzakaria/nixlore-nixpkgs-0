From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] materialcraft: init at 0.4.1
Date: Tue, 03 Nov 2026 22:42:06 +0000
Message-ID: <582860.patch.6986ff5d8010@nixpkgs.nixlore.dev>
In-Reply-To: <582860@nixpkgs.nixlore.dev>
References: <582860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582860/commits/6986ff5d801071eea2fc6b5716042e3d39865f16
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/materialcraft/package.nix | 96 +++++++++++++++++++++++
 1 file changed, 96 insertions(+)
 create mode 100644 pkgs/by-name/ma/materialcraft/package.nix

diff --git a/pkgs/by-name/ma/materialcraft/package.nix b/pkgs/by-name/ma/materialcraft/package.nix
new file mode 100644
index 000000000000..888da99232cb
--- /dev/null
+++ b/pkgs/by-name/ma/materialcraft/package.nix
@@ -0,0 +1,96 @@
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
+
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
+  pname = "materialcraft";
+  version = "0.4.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "storytold";
+    repo = "materialcraft";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iEc6f1vlhhqpC1qvyiiRvMBPgUYsamUfz74MEegwxUA=";
+  };
+
+  cargoHash = "sha256-bTeJ9q545kcNZDAn8ZCwC0RrERImNNl+uISBsLjK208=";
+
+  cargoBuildFlags = [
+    "--package=materialcraft"
+    "--package=materialcraft-cli"
+  ];
+
+  # MCP and automation tests bind loopback sockets.
+  __darwinAllowLocalNetworking = true;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm644 packaging/linux/ai.storyteller.materialcraft.desktop \
+      $out/share/applications/ai.storyteller.materialcraft.desktop
+    install -Dm644 packaging/linux/ai.storyteller.materialcraft.mime.xml \
+      $out/share/mime/packages/ai.storyteller.materialcraft.xml
+    mkdir -p $out/share/icons
+    cp -R assets/app-icon/hicolor $out/share/icons/
+  '';
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf --add-rpath ${lib.makeLibraryPath runtimeDeps} $out/bin/materialcraft
+  '';
+
+  # The `materialcraft` crate runs live GPU tests; software rendering in CI is too slow.
+  cargoTestFlags = [
+    "--package=materialcraft-cli"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Node-based procedural PBR material designer";
+    homepage = "https://github.com/storytold/materialcraft";
+    changelog = "https://github.com/storytold/materialcraft/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.OR [
+      lib.licenses.mit
+      lib.licenses.asl20
+    ];
+    maintainers = with lib.maintainers; [ cleboost ];
+    mainProgram = "materialcraft";
+  };
+})
