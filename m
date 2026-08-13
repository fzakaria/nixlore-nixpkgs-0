From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vellum: init at 0.6.0
Date: Thu, 13 Aug 2026 20:40:33 +0000
Message-ID: <552415.patch.256268f3fb92@nixpkgs.nixlore.dev>
In-Reply-To: <552415@nixpkgs.nixlore.dev>
References: <552415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552415/commits/256268f3fb92d26a35e8419b8ec5d571f625ef6a
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vellum/package.nix | 73 ++++++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/ve/vellum/package.nix

diff --git a/pkgs/by-name/ve/vellum/package.nix b/pkgs/by-name/ve/vellum/package.nix
new file mode 100644
index 000000000000..de66b9f9b8bf
--- /dev/null
+++ b/pkgs/by-name/ve/vellum/package.nix
@@ -0,0 +1,73 @@
+{
+  fetchFromGitHub,
+  installShellFiles,
+  lib,
+  libGL,
+  libxkbcommon,
+  makeBinaryWrapper,
+  pkg-config,
+  rustPlatform,
+  versionCheckHook,
+  vulkan-loader,
+  wayland,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "vellum";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "greyxp1";
+    repo = "vellum";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uWGaCeENwaqg2+wbtfgpDAjxIsJbgUcMnvSPauwjcBI=";
+  };
+
+  cargoHash = "sha256-quZW6jkGzvRHNgkJQS4entJyXeYftBOV89hKaFfQCDw=";
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeBinaryWrapper
+    pkg-config
+  ];
+
+  buildInputs = [
+    libxkbcommon
+    wayland
+  ];
+
+  postInstall = ''
+    manDir=$(find target -type d -path '*/build/vellum-*/out/man' -print -quit)
+    installManPage "$manDir"/*.1
+
+    wrapProgram $out/bin/vellum \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          libGL
+          vulkan-loader
+          wayland
+        ]
+      }
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Live screen annotation overlay for Wayland";
+    homepage = "https://github.com/greyxp1/vellum";
+    changelog = "https://github.com/greyxp1/vellum/releases/tag/v${finalAttrs.version}";
+    downloadPage = "https://github.com/greyxp1/vellum/releases";
+    license =
+      with lib.licenses;
+      AND [
+        isc
+        mit
+      ];
+    maintainers = with lib.maintainers; [ poz ];
+    platforms = lib.platforms.linux;
+    mainProgram = "vellum";
+  };
+})
