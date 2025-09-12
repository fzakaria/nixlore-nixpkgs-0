From: "timasoft" <tima.klester@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyprviz: init at 0.6.1
Date: Fri, 12 Sep 2025 19:12:55 +0000
Message-ID: <442448.patch.b2bc74053fbf@nixpkgs.nixlore.dev>
In-Reply-To: <442448@nixpkgs.nixlore.dev>
References: <442448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442448/commits/b2bc74053fbf353d5c45bb788353ff8325e59459
X-GitHub-Login: timasoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1

.
---
 pkgs/by-name/hy/hyprviz/package.nix | 50 +++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprviz/package.nix

diff --git a/pkgs/by-name/hy/hyprviz/package.nix b/pkgs/by-name/hy/hyprviz/package.nix
new file mode 100644
index 000000000000..f1ae3a741c08
--- /dev/null
+++ b/pkgs/by-name/hy/hyprviz/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  gtk4,
+  glib,
+  pango,
+  pkg-config,
+  wrapGAppsHook4,
+  hyprland,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hyprviz";
+  version = "0.6.1";
+
+  src = fetchFromGitHub {
+    owner = "timasoft";
+    repo = "hyprviz";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xiAP5Xy30IokRcR25ObXLeM7qKjVXgEv9fQZA2KDxOA=";
+  };
+
+  cargoHash = "sha256-FW0FGoJ/OPlujgB8OXsO+Y6J1piA7FywsuDm8MU4KfI=";
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtk4
+    glib
+    pango
+  ];
+
+  postInstall = ''
+    install -Dm644 hyprviz.desktop -t $out/share/applications
+  '';
+
+  meta = {
+    description = "GUI for configuring Hyprland";
+    homepage = "https://github.com/timasoft/hyprviz";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ timasoft ];
+    mainProgram = "hyprviz";
+    platforms = hyprland.meta.platforms;
+    changelog = "https://github.com/timasoft/hyprviz/releases/tag/v${finalAttrs.version}";
+  };
+})
