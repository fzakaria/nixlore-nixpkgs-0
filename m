From: "sophronesis" <oleksandr.buzynnyi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cadcraft: init at 0.6.2
Date: Fri, 09 Oct 2026 13:10:58 +0000
Message-ID: <572118.patch.87993ef88c98@nixpkgs.nixlore.dev>
In-Reply-To: <572118@nixpkgs.nixlore.dev>
References: <572118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572118/commits/87993ef88c9899b46dfd77e5f95369fb52ebcc25
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ca/cadcraft/package.nix | 131 +++++++++++++++++++++++++++
 1 file changed, 131 insertions(+)
 create mode 100644 pkgs/by-name/ca/cadcraft/package.nix

diff --git a/pkgs/by-name/ca/cadcraft/package.nix b/pkgs/by-name/ca/cadcraft/package.nix
new file mode 100644
index 000000000000..a98b4386c199
--- /dev/null
+++ b/pkgs/by-name/ca/cadcraft/package.nix
@@ -0,0 +1,131 @@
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
+  pname = "cadcraft";
+  version = "0.6.2";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "storytold";
+    repo = "cadcraft";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kyNUKQvYg9SLE7E7LD/qBMAcxueEPdP9XRz9+H82I1M=";
+  };
+
+  cargoHash = "sha256-ceBPm8kwhiqdpwgfFad/2lhiPVJeKrvbDLRAFYOofTI=";
+
+  cargoBuildFlags = [
+    "--package=cadcraft"
+    "--package=cadcraft-cli"
+  ];
+
+  # The cadcraft-cli mcp_connect tests talk to a fake app over a loopback TCP socket.
+  __darwinAllowLocalNetworking = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    patchelf
+    copyDesktopItems
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "ai.storyteller.cadcraft";
+      desktopName = "CADCraft";
+      genericName = "Computer-Aided Design";
+      comment = "Draft, dimension and plot 2D drawings; open DXF and DWG files";
+      exec = "cadcraft %F";
+      tryExec = "cadcraft";
+      icon = "ai.storyteller.cadcraft";
+      terminal = false;
+      startupNotify = true;
+      startupWMClass = "ai.storyteller.cadcraft";
+      categories = [
+        "Graphics"
+        "Engineering"
+        "VectorGraphics"
+      ];
+      keywords = [
+        "cad"
+        "drafting"
+        "dxf"
+        "dwg"
+        "drawing"
+        "engineering"
+        "architecture"
+        "mechanical"
+      ];
+      mimeTypes = [
+        "image/vnd.dxf"
+        "image/vnd.dwg"
+        "application/x-dxf"
+        "application/acad"
+      ];
+    })
+  ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm644 packaging/linux/ai.storyteller.cadcraft.mime.xml $out/share/mime/packages/ai.storyteller.cadcraft.xml
+    mkdir -p $out/share/icons
+    cp -R assets/app-icon/hicolor $out/share/icons/
+  '';
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf --add-rpath ${lib.makeLibraryPath runtimeDeps} $out/bin/cadcraft
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "2D drafting app for DXF and DWG drawings";
+    homepage = "https://github.com/storytold/cadcraft";
+    changelog = "https://github.com/storytold/cadcraft/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.OR [
+      lib.licenses.mit
+      lib.licenses.asl20
+    ];
+    maintainers = with lib.maintainers; [ sophronesis ];
+    mainProgram = "cadcraft";
+    platforms = rustc.meta.platforms;
+  };
+})
