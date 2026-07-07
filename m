From: "Will Lehnertz" <6597817+packetThrower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zorite: init at 0.13.0
Date: Tue, 07 Jul 2026 22:50:13 +0000
Message-ID: <539400.patch.d68804da1f58@nixpkgs.nixlore.dev>
In-Reply-To: <539400@nixpkgs.nixlore.dev>
References: <539400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539400/commits/d68804da1f58587253bbc3971e3089c383b3049c
X-GitHub-Login: packetThrower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/zo/zorite/package.nix | 101 +++++++++++++++++++++++++++++
 1 file changed, 101 insertions(+)
 create mode 100644 pkgs/by-name/zo/zorite/package.nix

diff --git a/pkgs/by-name/zo/zorite/package.nix b/pkgs/by-name/zo/zorite/package.nix
new file mode 100644
index 000000000000..0fb9f4a1adb2
--- /dev/null
+++ b/pkgs/by-name/zo/zorite/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  copyDesktopItems,
+  makeDesktopItem,
+  pkg-config,
+  openssl,
+  sqlcipher,
+  wayland,
+  libxkbcommon,
+  vulkan-loader,
+  fontconfig,
+  freetype,
+  libx11,
+  libxcb,
+  libxcb-util,
+  libGL,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "zorite";
+  version = "0.13.0";
+
+  src = fetchFromGitHub {
+    owner = "packetThrower";
+    repo = "zorite";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kJSqBA6dnlFQQkadJ98+GcISJKTOyalTDamD+87pBsc=";
+  };
+
+  # Covers the crates.io and git dependencies (gpui and friends) in one hash.
+  cargoHash = "sha256-7yHJWyyrXlmHGKywm3lcPqnstwKO1BmaXqazuIjLOvo=";
+
+  nativeBuildInputs = [
+    pkg-config
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    # cargoSetupHook makes rusqlite link these instead of its bundled
+    # SQLCipher and vendored OpenSSL.
+    openssl
+    sqlcipher
+    wayland
+    libxkbcommon
+    fontconfig
+    freetype
+    libx11
+    libxcb
+    libxcb-util
+  ];
+
+  postFixup = ''
+    # gpui dlopens Vulkan and the Wayland/X11 client libraries at runtime
+    # rather than linking them; libGL lets wgpu fall back to OpenGL when
+    # Vulkan is unavailable.
+    patchelf --add-rpath ${
+      lib.makeLibraryPath [
+        libGL
+        wayland
+        libxkbcommon
+        vulkan-loader
+      ]
+    } $out/bin/zorite
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "zorite";
+      desktopName = "Zorite";
+      comment = "Local-first Markdown daily journal";
+      exec = "zorite";
+      icon = "zorite";
+      categories = [ "Office" ];
+    })
+  ];
+
+  postInstall = ''
+    install -Dm644 resources/icons/icon.png \
+      $out/share/icons/hicolor/512x512/apps/zorite.png
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Local-first, Markdown daily-journal desktop app with wiki-links, whiteboards, and PDF annotation";
+    homepage = "https://packetthrower.github.io/zorite/";
+    changelog = "https://github.com/packetThrower/zorite/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ packetThrower ];
+    mainProgram = "zorite";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
