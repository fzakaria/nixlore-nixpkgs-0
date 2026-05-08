From: "sophronesis" <oleksandr.buzynnyi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland-preview-share-picker: init at 0.2.1
Date: Fri, 08 May 2026 10:58:41 +0000
Message-ID: <518025.patch.7ea0e2f9c87c@nixpkgs.nixlore.dev>
In-Reply-To: <518025@nixpkgs.nixlore.dev>
References: <518025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518025/commits/7ea0e2f9c87c9932444bd2bd3fafcd1c88ada443
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative share picker for hyprland with window and monitor previews.
Launched by xdg-desktop-portal-hyprland to let the user pick a window or
monitor when sharing the screen, with live thumbnails via the hyprland
toplevel-export protocol.

Assisted-by: Claude Code (claude-opus-4-7)
Co-Authored-By: Claude Opus 4.7 (1M context) <noreply@anthropic.com>
---
 .../hyprland-preview-share-picker/package.nix | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprland-preview-share-picker/package.nix

diff --git a/pkgs/by-name/hy/hyprland-preview-share-picker/package.nix b/pkgs/by-name/hy/hyprland-preview-share-picker/package.nix
new file mode 100644
index 000000000000..e298a9b587c9
--- /dev/null
+++ b/pkgs/by-name/hy/hyprland-preview-share-picker/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  glib,
+  gtk4,
+  gtk4-layer-shell,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hyprland-preview-share-picker";
+  version = "0.2.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "WhySoBad";
+    repo = "hyprland-preview-share-picker";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-Zztb0soSN/NynWnBIGPuUNRKt2xSx/+f+QpYIPRyRdc=";
+  };
+
+  cargoHash = "sha256-AqX9jKj7JLEx1SLefyaWYGbRdk0c3H/NDTIsZy6B6hY=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    glib
+    gtk4
+    gtk4-layer-shell
+  ];
+
+  strictDeps = true;
+
+  postInstall = ''
+    $out/bin/hyprland-preview-share-picker schema > schema.json
+    install -Dm0644 schema.json -t $out/share/hyprland-preview-share-picker
+  '';
+
+  meta = {
+    description = "Alternative share picker for hyprland with window and monitor previews";
+    homepage = "https://github.com/WhySoBad/hyprland-preview-share-picker";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sophronesis ];
+    platforms = lib.platforms.linux;
+    mainProgram = "hyprland-preview-share-picker";
+  };
+})
