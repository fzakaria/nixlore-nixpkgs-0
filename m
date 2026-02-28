From: "TornaxO7" <tornax@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vibe-audio-visualizer: init at v3.0.0
Date: Sat, 28 Feb 2026 08:09:37 +0000
Message-ID: <495129.patch.d1a622bdf06f@nixpkgs.nixlore.dev>
In-Reply-To: <495129@nixpkgs.nixlore.dev>
References: <495129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495129/commits/d1a622bdf06faf8af6642a95f43f82dcb6851cc1
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vi/vibe-audio-visualizer/package.nix      | 70 +++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/vi/vibe-audio-visualizer/package.nix

diff --git a/pkgs/by-name/vi/vibe-audio-visualizer/package.nix b/pkgs/by-name/vi/vibe-audio-visualizer/package.nix
new file mode 100644
index 000000000000..7291a087292c
--- /dev/null
+++ b/pkgs/by-name/vi/vibe-audio-visualizer/package.nix
@@ -0,0 +1,70 @@
+{
+  rustPlatform,
+  lib,
+  pkg-config,
+  fetchFromGitHub,
+  alsa-lib,
+  libGL,
+  libxkbcommon,
+  wayland,
+  libgbm,
+  vulkan-loader,
+  vulkan-validation-layers,
+  vulkan-tools,
+  makeWrapper,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "vibe-audio-visualizer";
+  version = "3.0.0";
+
+  src = fetchFromGitHub {
+    owner = "TornaxO7";
+    repo = "vibe";
+    tag = "vibe-v${finalAttrs.version}";
+    hash = "sha256-zyPcEixrn0C2xpXeonaTWGaG0h72Qm4m1GrPv8YVdWo=";
+  };
+
+  cargoHash = "sha256-6FV1tJAkk8nCeA6q/RMim4AvFsZI4BrgRbUrucaGYkE=";
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    alsa-lib
+    wayland
+    libGL
+    libxkbcommon
+    vulkan-loader
+    vulkan-validation-layers
+    vulkan-tools
+    libgbm
+  ];
+
+  # tests require a gpu (which requires `hardware.graphics.enable = true`)
+  doCheck = false;
+
+  postInstall = ''
+    wrapProgram $out/bin/vibe \
+      --suffix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          # Without wayland in library path, this warning is raised:
+          # "No windowing system present. Using surfaceless platform"
+          wayland
+          # Without vulkan-loader present, wgpu won't find any adapter
+          vulkan-loader
+          libgbm
+        ]
+      }
+  '';
+
+  meta = {
+    description = "Wayland desktop audio visualizer";
+    homepage = "https://github.com/TornaxO7/vibe";
+    license = lib.licenses.agpl3Plus;
+    mainProgram = "vibe";
+    maintainers = with lib.maintainers; [ tornax ];
+    platforms = lib.platforms.linux;
+  };
+})
