From: "Henri Peurasaari" <henri.peurasaari@helsinki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raphael-xiv: init at 0.28.6
Date: Tue, 10 Mar 2026 11:27:13 +0000
Message-ID: <498518.patch.1a8384c1545c@nixpkgs.nixlore.dev>
In-Reply-To: <498518@nixpkgs.nixlore.dev>
References: <498518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498518/commits/1a8384c1545c26f728d081869387a172b0ed5953
X-GitHub-Login: hekazu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raphael-xiv/package.nix | 84 +++++++++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/ra/raphael-xiv/package.nix

diff --git a/pkgs/by-name/ra/raphael-xiv/package.nix b/pkgs/by-name/ra/raphael-xiv/package.nix
new file mode 100644
index 000000000000..e4469a5230f1
--- /dev/null
+++ b/pkgs/by-name/ra/raphael-xiv/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  libGL,
+  libxkbcommon,
+  wayland,
+  libx11,
+  libxcursor,
+  libxi,
+  vulkan-loader,
+  copyDesktopItems,
+  makeDesktopItem,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "raphael-xiv";
+  version = "0.28.6";
+
+  src = fetchFromGitHub {
+    owner = "KonaeAkira";
+    repo = "raphael-rs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YsHOakC1lSwozEO3I5RqPIYuoxNFOvoOrb81dexv9qc=";
+  };
+
+  cargoHash = "sha256-CRGBPDt3fCDfmSTY6sPzBU9YocJ5G5wewQ5P6eFZlV0=";
+
+  nativeBuildInputs = [
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    libGL
+    libxkbcommon
+    libx11
+    libxcursor
+    libxi
+    vulkan-loader
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    wayland
+  ];
+
+  cargoBuildFlags = [
+    "--package"
+    "raphael-xiv"
+    "--package"
+    "raphael-cli"
+  ];
+
+  preInstall = ''
+    mkdir -p "$out/share/icons/hicolor/64x64/apps"
+    cp assets/favicon-64x64.png "$out/share/icons/hicolor/64x64/apps/raphael-xiv.png"
+  '';
+
+  # The GUI application needs most of the buildInputs at runtime, with the exception of libGL
+  postFixup = ''
+    patchelf --set-rpath "${lib.makeLibraryPath (lib.lists.remove libGL finalAttrs.buildInputs)}" \
+      "$out/bin/raphael-xiv"
+  '';
+
+  __structuredAttrs = true;
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = finalAttrs.pname;
+      exec = "raphael-xiv";
+      icon = "raphael-xiv";
+      desktopName = "Raphael XIV";
+      comment = finalAttrs.meta.description;
+    })
+  ];
+
+  meta = {
+    description = "Crafting macro solver for Final Fantasy XIV";
+    homepage = "https://github.com/KonaeAkira/raphael-rs";
+    changelog = "https://github.com/KonaeAkira/raphael-rs/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ hekazu ];
+    mainProgram = "raphael-xiv";
+    platforms = lib.platforms.all;
+  };
+})
