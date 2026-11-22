From: "masanork" <2642715+masanork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ibisoffice: init at 0.8.9
Date: Sun, 22 Nov 2026 07:59:22 +0000
Message-ID: <591630.patch.8ae518ec32cd@nixpkgs.nixlore.dev>
In-Reply-To: <591630@nixpkgs.nixlore.dev>
References: <591630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591630/commits/8ae518ec32cddfb06dec2fac2b36588eb7b818d1
X-GitHub-Login: masanork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/ib/ibisoffice/package.nix | 88 ++++++++++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 pkgs/by-name/ib/ibisoffice/package.nix

diff --git a/pkgs/by-name/ib/ibisoffice/package.nix b/pkgs/by-name/ib/ibisoffice/package.nix
new file mode 100644
index 000000000000..50c05a93d5a6
--- /dev/null
+++ b/pkgs/by-name/ib/ibisoffice/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  makeWrapper,
+  fontconfig,
+  freetype,
+  libxcb,
+  libxkbcommon,
+  vulkan-loader,
+  wayland,
+  libglvnd,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ibisoffice";
+  version = "0.8.9";
+
+  src = fetchFromGitHub {
+    owner = "ibisjp";
+    repo = "ibis-office";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-xywdNB5sojzkOJsp6fTYK3qrELQ+uzWt6jp0TZUHsmI=";
+  };
+  cargoHash = "sha256-jUee0wHppCZA2QWPfR5O6eyVbbCycCAnGz5asK4CFuI=";
+
+  cargoBuildFlags = [
+    "-p"
+    "ibis-office-app"
+  ];
+  # The app tests enable DOCX scenarios that include fixtures omitted from the public release.
+  doCheck = false;
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+  buildInputs = [
+    fontconfig
+    freetype
+    libxcb
+    libxkbcommon
+    wayland
+  ];
+
+  env = {
+    CARGO_PROFILE_RELEASE_INCREMENTAL = "false";
+    CARGO_PROFILE_RELEASE_LTO = "false";
+  };
+
+  postInstall = ''
+    install -Dm644 crates/ibis-office-app/linux/ibisoffice.desktop \
+      "$out/share/applications/ibisoffice.desktop"
+    install -Dm644 crates/ibis-office-app/linux/jp.ne.ibis.ibisOffice.metainfo.xml \
+      "$out/share/metainfo/jp.ne.ibis.ibisOffice.metainfo.xml"
+    for size in 16 24 32 48 256; do
+      install -Dm644 "crates/ibis-office-shell/logo/png/ico/ibisOffice_icon_win_''${size}px_transparent.png" \
+        "$out/share/icons/hicolor/''${size}x''${size}/apps/ibisoffice.png"
+    done
+    install -Dm644 -t "$out/share/ibisOffice/artborders" \
+      crates/ibis-formats/data/artborders/{OfficeOpenXML-WordprocessingMLArtBorders.zip,ECMA-NOTICE.txt}
+    install -Dm644 -t "$out/share/doc/ibisOffice" LICENSE NOTICE COMMERCIAL-LICENSE.md
+    install -Dm644 crates/ibis-office-app/linux/license.md "$out/share/doc/ibisOffice/third-party-licenses.md"
+    install -Dm644 crates/ibis-office-render/fonts/carlito/OFL.txt "$out/share/doc/ibisOffice/Carlito-OFL.txt"
+    wrapProgram "$out/bin/ibisOffice" \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          libglvnd
+          vulkan-loader
+          wayland
+        ]
+      }"
+  '';
+
+  meta = {
+    description = "Office suite for documents, spreadsheets, and presentations";
+    homepage = "https://github.com/ibisjp/ibis-office";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "ibisOffice";
+    maintainers = [ lib.maintainers.masanork ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
