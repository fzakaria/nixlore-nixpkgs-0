From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfcraft: init at 0.14.0
Date: Tue, 27 Oct 2026 10:26:54 +0000
Message-ID: <579616.patch.2d6d12cbf60a@nixpkgs.nixlore.dev>
In-Reply-To: <579616@nixpkgs.nixlore.dev>
References: <579616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579616/commits/2d6d12cbf60ac900f51ebadd18fca9731e7f3c0b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit baac8935f222bf8cb91977768a14a7ed644a8dbb)
---
 pkgs/by-name/pd/pdfcraft/package.nix | 117 +++++++++++++++++++++++++++
 1 file changed, 117 insertions(+)
 create mode 100644 pkgs/by-name/pd/pdfcraft/package.nix

diff --git a/pkgs/by-name/pd/pdfcraft/package.nix b/pkgs/by-name/pd/pdfcraft/package.nix
new file mode 100644
index 000000000000..e4491a71e837
--- /dev/null
+++ b/pkgs/by-name/pd/pdfcraft/package.nix
@@ -0,0 +1,117 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  rustc,
+  versionCheckHook,
+  fetchFromGitHub,
+  pkg-config,
+  patchelf,
+  vulkan-loader,
+  libxkbcommon,
+  libx11,
+  libxcb,
+  libxcursor,
+  libxi,
+  libxrandr,
+  wayland,
+  dbus,
+  craft-fonts,
+
+  nix-update-script,
+}:
+
+let
+  runtimeDeps = [
+    libxkbcommon
+    libx11
+    libxcb
+    libxcursor
+    libxi
+    wayland
+    vulkan-loader
+    libxrandr
+    dbus
+  ];
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "pdfcraft";
+  version = "0.14.0";
+
+  src = fetchFromGitHub {
+    owner = "storytold";
+    repo = "pdfcraft";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UCTQr6j4TqPXQWH410cF6DZC0vK59QFv1FAWzxdDjwA=";
+  };
+
+  cargoHash = "sha256-L0fC96fLlwTq0Gu0CSL9swKzZe4lcgLFsMsaIk3CxuY=";
+
+  # rten-gemm uses AVX512-VNNI intrinsics that fail to compile with nixpkgs rustc.
+  postPatch = lib.optionalString stdenv.hostPlatform.isx86_64 ''
+        substituteInPlace "$cargoDepsCopy"/source-registry-0/rten-gemm-*/src/i8dot.rs \
+          --replace-fail \
+          '            if let Some(isa) = x86_64::Avx512VnniIsa::new() {
+                    return unsafe { dispatch_avx512_vnni(isa, self) };
+                }
+    ' \
+          ""
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  env = {
+    CRAFT_FONTS_DIR = "${craft-fonts}";
+    CRAFT_FONTS_REQUIRED = "1";
+  };
+
+  cargoBuildFlags = [
+    "--package=pdfcraft"
+    "--package=pdfcraft-cli"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    patchelf
+  ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm644 packaging/linux/ai.storyteller.pdfcraft.desktop \
+      $out/share/applications/ai.storyteller.pdfcraft.desktop
+    mkdir -p $out/share/icons
+    cp -R assets/app-icon/hicolor $out/share/icons/
+  '';
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf --add-rpath ${lib.makeLibraryPath runtimeDeps} $out/bin/pdfcraft
+  '';
+
+  # The `pdfcraft` crate runs live GPU tests; software rendering in CI is too slow.
+  cargoTestFlags = [
+    "--package=pdfcraft-cli"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Open-source PDF workbench for reading, organizing, and securing documents";
+    homepage = "https://github.com/storytold/pdfcraft";
+    changelog = "https://github.com/storytold/pdfcraft/releases/tag/v${finalAttrs.version}";
+    license =
+      with lib.licenses;
+      AND [
+        (OR [
+          mit
+          asl20
+        ])
+        ofl
+      ];
+    maintainers = with lib.maintainers; [ cleboost ];
+    mainProgram = "pdfcraft";
+    platforms = rustc.meta.platforms;
+  };
+})
