From: "John Rinehart" <johnrichardrinehart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wdotool: init at 0.5.3
Date: Thu, 03 Sep 2026 16:57:31 +0000
Message-ID: <559597.patch.3f7b95432231@nixpkgs.nixlore.dev>
In-Reply-To: <559597@nixpkgs.nixlore.dev>
References: <559597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559597/commits/3f7b954322319533350e263304ae4aa3766671ea
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Oh My Pi using OpenAI Codex (GPT-5.6)
---
 pkgs/by-name/wd/wdotool/package.nix | 55 +++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/wd/wdotool/package.nix

diff --git a/pkgs/by-name/wd/wdotool/package.nix b/pkgs/by-name/wd/wdotool/package.nix
new file mode 100644
index 000000000000..4bc9e438be80
--- /dev/null
+++ b/pkgs/by-name/wd/wdotool/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  rustPlatform,
+  stdenv,
+  fetchFromGitHub,
+  libxkbcommon,
+  nix-update-script,
+  pkg-config,
+  versionCheckHook,
+  wayland,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "wdotool";
+  version = "0.5.3";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "cushycush";
+    repo = "wdotool";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kmEMkkU5cy2AqEzbpm4Dp+FzguzldzWqD5KSr7uskLE=";
+  };
+
+  cargoHash = "sha256-0sifatYl+aGX+on2mXlMJg7/zKjpORNV3pEv9ZcdZZI=";
+
+  cargoBuildFlags = [ "--package=wdotool" ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    libxkbcommon
+    wayland
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Wayland-native input and window automation tool";
+    homepage = "https://github.com/cushycush/wdotool";
+    changelog = "https://github.com/cushycush/wdotool/releases/tag/v${finalAttrs.version}";
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
+    maintainers = with lib.maintainers; [ johnrichardrinehart ];
+    mainProgram = "wdotool";
+    platforms = lib.platforms.linux;
+  };
+})
