From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] photocraft: init at 0.3.0
Date: Wed, 07 Oct 2026 16:46:38 +0000
Message-ID: <571416.patch.fcfff25833f8@nixpkgs.nixlore.dev>
In-Reply-To: <571416@nixpkgs.nixlore.dev>
References: <571416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571416/commits/fcfff25833f8f30ff984609ca8498fad0fe7ecb8
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/storytold/photocraft/releases/tag/v0.3.0

Assisted-by: Cursor (Composer 2.5)
---
 pkgs/by-name/ph/photocraft/package.nix | 88 ++++++++++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 pkgs/by-name/ph/photocraft/package.nix

diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
new file mode 100644
index 000000000000..2549afbe3815
--- /dev/null
+++ b/pkgs/by-name/ph/photocraft/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  makeWrapper,
+  vulkan-loader,
+  libxkbcommon,
+  libx11,
+  libxcb,
+  libxcursor,
+  libxi,
+  wayland,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "photocraft";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "storytold";
+    repo = "photocraft";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MpvMiONXNd3w/NUQI3xZ8SKJFor42w0sxHHEFHnXgGw=";
+  };
+
+  cargoHash = "sha256-GytJ3eaPf18GDgAPxbKCZ6ibrxzLcnht4KLC/0UxrbM=";
+
+  cargoBuildFlags = [
+    "--package"
+    "photocraft"
+    "--package"
+    "photocraft-cli"
+  ];
+
+  cargoTestFlags = [
+    "--package"
+    "photocraft-cli"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    libxkbcommon
+    libx11
+    libxcb
+    libxcursor
+    libxi
+    wayland
+    vulkan-loader
+  ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm444 $sourceRoot/packaging/linux/ai.storyteller.photocraft.desktop \
+      $out/share/applications/ai.storyteller.photocraft.desktop
+    substituteInPlace $out/share/applications/ai.storyteller.photocraft.desktop \
+      --replace-fail 'Exec=photocraft %F' "Exec=$out/bin/photocraft %F"
+
+    for size in 16 24 32 48 64 128 256 512; do
+      install -Dm444 \
+        $sourceRoot/assets/app-icon/hicolor/''${size}x''${size}/apps/ai.storyteller.photocraft.png \
+        $out/share/icons/hicolor/''${size}x''${size}/apps/ai.storyteller.photocraft.png
+    done
+    install -Dm444 \
+      $sourceRoot/assets/app-icon/hicolor/scalable/apps/ai.storyteller.photocraft.svg \
+      $out/share/icons/hicolor/scalable/apps/ai.storyteller.photocraft.svg
+
+    wrapProgram $out/bin/photocraft \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Open-source, native image editor with layered PSD/PSB support";
+    homepage = "https://github.com/storytold/photocraft";
+    changelog = "https://github.com/storytold/photocraft/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ cleboost ];
+    mainProgram = "photocraft";
+    platforms = lib.platforms.linux;
+  };
+})
