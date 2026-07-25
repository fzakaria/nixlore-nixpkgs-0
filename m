From: "Jonaz Thern" <info@thern.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] moraine: init at 0.2.2
Date: Sat, 25 Jul 2026 21:05:56 +0000
Message-ID: <545756.patch.5c4d34e41402@nixpkgs.nixlore.dev>
In-Reply-To: <545756@nixpkgs.nixlore.dev>
References: <545756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545756/commits/5c4d34e4140272febf648a7b20886464796cf137
X-GitHub-Login: TheJonaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 4.8 via Claude Code
---
 pkgs/by-name/mo/moraine/package.nix | 76 +++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/mo/moraine/package.nix

diff --git a/pkgs/by-name/mo/moraine/package.nix b/pkgs/by-name/mo/moraine/package.nix
new file mode 100644
index 000000000000..f0e87c90e347
--- /dev/null
+++ b/pkgs/by-name/mo/moraine/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  wrapGAppsHook4,
+  gtk4,
+  glib,
+  rsync,
+  openssh,
+  rclone,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "moraine";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "TheJonaz";
+    repo = "moraine-backup";
+    tag = "v${version}";
+    hash = "sha256-0IrD43U7N0mAVr/YPP2NIMPWDxJGLCpeZG16X3kVARU=";
+  };
+
+  cargoHash = "sha256-06puLUEUckzKFPdySP1A1E739VwK1FKDpxrsHB+a8O4=";
+
+  __structuredAttrs = true;
+
+  buildFeatures = [ "gui" ];
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+  ];
+  buildInputs = [
+    gtk4
+    glib
+  ];
+
+  # Requires moraine >= 0.1.19: assets are resolved via XDG_DATA_DIRS, which
+  # wrapGAppsHook4 points at $out/share.
+  postInstall = ''
+    install -Dm644 assets/moraine-gui.desktop \
+      $out/share/applications/io.thern.moraine.desktop
+    install -Dm644 assets/moraine.svg \
+      $out/share/icons/hicolor/scalable/apps/moraine.svg
+    install -Dm644 assets/moraine-256.png \
+      $out/share/icons/hicolor/256x256/apps/moraine.png
+    for a in hero-bg.png moraine-64.png moraine-256.png; do
+      install -Dm644 "assets/$a" "$out/share/moraine/assets/$a"
+    done
+  '';
+
+  # rsync / ssh / rclone on the runtime PATH (wrapGAppsHook4 applies these when
+  # it wraps both binaries — no separate wrapProgram, so no double-wrapping).
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      rsync
+      openssh
+      rclone
+    ])
+  ];
+
+  meta = {
+    description = "Snapshot-based backup over SSH/rsync and rclone (CLI + GTK app)";
+    homepage = "https://moraine.thern.io";
+    changelog = "https://github.com/TheJonaz/moraine-backup/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "moraine";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ thejonaz ];
+  };
+}
