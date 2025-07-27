From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] palettum: init at 0.6.1
Date: Sun, 27 Jul 2025 07:23:28 +0000
Message-ID: <428795.patch.dc01c7e26fa0@nixpkgs.nixlore.dev>
In-Reply-To: <428795@nixpkgs.nixlore.dev>
References: <428795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428795/commits/dc01c7e26fa0e1fb4ea12d62a07e739d9392ca67
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/palettum/package.nix | 54 ++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/pa/palettum/package.nix

diff --git a/pkgs/by-name/pa/palettum/package.nix b/pkgs/by-name/pa/palettum/package.nix
new file mode 100644
index 000000000000..c5d6eabbf8f2
--- /dev/null
+++ b/pkgs/by-name/pa/palettum/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  ffmpeg,
+  vulkan-loader,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "palettum";
+  version = "0.6.1";
+
+  src = fetchFromGitHub {
+    owner = "arrowpc";
+    repo = "palettum";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xJGXLJPsfrU/BiS2GuEoJNbXaQZbbkZaArf4otiUqqA=";
+  };
+
+  cargoHash = "sha256-c1Xx7U7OU9hcjHNEkFAJ1dYksZq0rL6QcSKGGXuUJYY=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    ffmpeg
+    vulkan-loader
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI tool that lets you recolor images, GIFs and videos";
+    longDescription = ''
+      Palettum is a web app and CLI tool that lets you recolor images,
+      GIFs, and videos with any custom palette of your choosing. It
+      lets you apply any custom palette by either snapping each pixel
+      to its closest color (ideal for pixel-art styles), or blending
+      the palette as a filter for a smoother effect.
+    '';
+    homepage = "https://github.com/arrowpc/palettum";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "palettum";
+  };
+})
