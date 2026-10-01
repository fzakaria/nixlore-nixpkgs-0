From: "Dominik Chrastecky" <dominik@chrastecky.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] photosuite: init at 0.9.15
Date: Thu, 01 Oct 2026 09:59:16 +0000
Message-ID: <568968.patch.59e709c0eac5@nixpkgs.nixlore.dev>
In-Reply-To: <568968@nixpkgs.nixlore.dev>
References: <568968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568968/commits/59e709c0eac534b22d2f98418b405e706fb6284e
X-GitHub-Login: RikudouSage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/photosuite/package.nix | 85 ++++++++++++++++++++++++++
 1 file changed, 85 insertions(+)
 create mode 100644 pkgs/by-name/ph/photosuite/package.nix

diff --git a/pkgs/by-name/ph/photosuite/package.nix b/pkgs/by-name/ph/photosuite/package.nix
new file mode 100644
index 000000000000..6cd1d94526b9
--- /dev/null
+++ b/pkgs/by-name/ph/photosuite/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeDesktopItem,
+  wrapGAppsHook3,
+  nodejs,
+  pkg-config,
+  llvmPackages,
+  cups,
+  libayatana-appindicator,
+  librsvg,
+  openssl,
+  webkitgtk_4_1,
+  xdotool,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "photosuite";
+  version = "0.9.15";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "eolix";
+    repo = "photosuite";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-O9VHpiAfgkamABBmKC7vEf/uO990+Q2zSgXQRe1MhW0=";
+  };
+
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = "src-tauri";
+  cargoHash = "sha256-q9QRmI3pSP+MB9tGih05376IE3/X55PMzrJ0nwJIh60=";
+
+  LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
+  BINDGEN_EXTRA_CLANG_ARGS = "-isystem ${cups.dev}/include -isystem ${llvmPackages.stdenv.cc.libc.dev}/include";
+
+  nativeBuildInputs = [
+    nodejs
+    pkg-config
+    wrapGAppsHook3
+    llvmPackages.libclang
+  ];
+
+  buildInputs = [
+    cups
+    libayatana-appindicator
+    librsvg
+    openssl
+    webkitgtk_4_1
+    xdotool
+  ];
+
+  postPatch = ''
+    node scripts/repair-vendor-symlinks.mjs src
+  '';
+
+  postInstall = ''
+    install -Dm644 src-tauri/icons/128x128.png \
+      $out/share/icons/hicolor/128x128/apps/photosuite.png
+    install -Dm644 ${
+      makeDesktopItem {
+        name = "photosuite";
+        desktopName = "PhotoSuite";
+        comment = "Advanced image editor";
+        exec = "photosuite";
+        icon = "photosuite";
+        categories = [
+          "Graphics"
+          "2DGraphics"
+          "RasterGraphics"
+        ];
+      }
+    }/share/applications/photosuite.desktop \
+      $out/share/applications/photosuite.desktop
+  '';
+
+  meta = {
+    description = "Advanced desktop image editor";
+    homepage = "https://github.com/eolix/photosuite";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "photosuite";
+    platforms = lib.platforms.linux;
+  };
+})
