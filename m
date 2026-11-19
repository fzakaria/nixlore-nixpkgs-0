From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-blocks: init at 0.11.0
Date: Thu, 19 Nov 2026 09:16:43 +0000
Message-ID: <590294.patch.78a0aaf8012e@nixpkgs.nixlore.dev>
In-Reply-To: <590294@nixpkgs.nixlore.dev>
References: <590294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590294/commits/78a0aaf8012e32ed669e56e223073144b80f073d
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-blocks/package.nix | 119 ++++++++++++++++++++++++
 1 file changed, 119 insertions(+)
 create mode 100644 pkgs/by-name/op/open-blocks/package.nix

diff --git a/pkgs/by-name/op/open-blocks/package.nix b/pkgs/by-name/op/open-blocks/package.nix
new file mode 100644
index 000000000000..23ce32c7e979
--- /dev/null
+++ b/pkgs/by-name/op/open-blocks/package.nix
@@ -0,0 +1,119 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  autoPatchelfHook,
+  copyDesktopItems,
+  makeDesktopItem,
+  makeWrapper,
+  alsa-lib,
+  dbus,
+  libGL,
+  libpulseaudio,
+  libx11,
+  libxcursor,
+  libxext,
+  libxi,
+  libxinerama,
+  libxkbcommon,
+  libxrandr,
+  libxscrnsaver,
+  libxxf86vm,
+  nix-update-script,
+  udev,
+  vulkan-loader,
+  wayland,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "open-blocks";
+  version = "0.11.0";
+
+  src = fetchzip {
+    url = "https://github.com/icosa-foundation/open-blocks/releases/download/${finalAttrs.version}/OpenBlocks_Linux_${finalAttrs.version}.zip";
+    hash = "sha256-QUUkKwjE6KyFrjuFAI6ewcACjQFbKFhVrWdpMJ4crwo=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    copyDesktopItems
+    makeWrapper
+  ];
+
+  runtimeDependencies = [
+    alsa-lib
+    dbus
+    libGL
+    libpulseaudio
+    libx11
+    libxcursor
+    libxext
+    libxi
+    libxinerama
+    libxkbcommon
+    libxrandr
+    libxscrnsaver
+    libxxf86vm
+    udev
+    vulkan-loader
+    wayland
+  ];
+
+  buildInputs = finalAttrs.runtimeDependencies ++ [
+    stdenv.cc.cc.lib
+    zlib
+  ];
+
+  appendRunpaths = [
+    (lib.makeLibraryPath finalAttrs.runtimeDependencies)
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/opt/open-blocks"
+    cp -r * "$out/opt/open-blocks/"
+    chmod +x "$out/opt/open-blocks/OpenBlocks"
+
+    mkdir -p "$out/bin"
+    makeWrapper "$out/opt/open-blocks/OpenBlocks" "$out/bin/open-blocks" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.runtimeDependencies}"
+
+    mkdir -p "$out/share/icons/hicolor/128x128/apps"
+    ln -s "$out/opt/open-blocks/OpenBlocks_Data/Resources/UnityPlayer.png" "$out/share/icons/hicolor/128x128/apps/open-blocks.png"
+    ln -s "$out/bin/open-blocks" "$out/bin/OpenBlocks"
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "open-blocks";
+      desktopName = "Open Blocks";
+      comment = finalAttrs.meta.description;
+      icon = "open-blocks";
+      exec = "open-blocks";
+      categories = [
+        "Graphics"
+        "3DGraphics"
+      ];
+    })
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Open source evolution of Google Blocks for 3D modeling";
+    homepage = "https://openblocks.app";
+    changelog = "https://github.com/icosa-foundation/open-blocks/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    teams = with lib.teams; [ ngi ];
+    mainProgram = "open-blocks";
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
