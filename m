From: "Kexuan Yang" <kexuan.yang@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mulu: init at 1.2.4
Date: Mon, 12 Oct 2026 03:08:24 +0000
Message-ID: <573052.patch.ee0ca4aa67f8@nixpkgs.nixlore.dev>
In-Reply-To: <573052@nixpkgs.nixlore.dev>
References: <573052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573052/commits/ee0ca4aa67f8a11b05a9f5d4e4d1c17b1f981883
X-GitHub-Login: yangkx1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Kexuan Yang <kexuan.yang@gmail.com>
---
 pkgs/by-name/mu/mulu/package.nix | 78 ++++++++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/mu/mulu/package.nix

diff --git a/pkgs/by-name/mu/mulu/package.nix b/pkgs/by-name/mu/mulu/package.nix
new file mode 100644
index 000000000000..ac53190e6284
--- /dev/null
+++ b/pkgs/by-name/mu/mulu/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  fontconfig,
+  freetype,
+  libxkbcommon,
+  libxcb,
+  wayland,
+  vulkan-loader,
+  libGL,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mulu";
+  version = "1.2.4";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "yangkx1024";
+    repo = "mulu";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RNgEA0nnmN8s2eTz137F11AUuaVtq4eT7owGeqPVZCc=";
+  };
+
+  cargoHash = "sha256-u8/J+PHtTN/zptsf3s4rBcJOXeDQC0sHfEwJZGZzXBc=";
+
+  # The in-app updater pings GitHub releases; updates come through nixpkgs.
+  buildNoDefaultFeatures = true;
+
+  # Upstream has no test suite; `cargo test` would only rebuild the crate graph.
+  doCheck = false;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    fontconfig
+    freetype
+    libxkbcommon
+    libxcb
+  ];
+
+  postInstall = ''
+    install -Dm644 mulu.desktop -t $out/share/applications
+    for icon in linux-icons/*.png; do
+      install -Dm644 "$icon" "$out/share/icons/hicolor/$(basename "$icon" .png)/apps/mulu.png"
+    done
+  '';
+
+  # GPUI dlopens the graphics and windowing libraries at runtime.
+  postFixup = ''
+    patchelf $out/bin/mulu --add-rpath ${
+      lib.makeLibraryPath [
+        libGL
+        vulkan-loader
+        wayland
+      ]
+    }
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Lightweight MTP client for browsing files on Android phones and cameras";
+    homepage = "https://github.com/yangkx1024/mulu";
+    changelog = "https://github.com/yangkx1024/mulu/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ yangkx1024 ];
+    mainProgram = "mulu";
+    platforms = lib.platforms.linux;
+  };
+})
