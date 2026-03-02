From: "rafanochi" <zawkindev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] xinux-module-manager: init at 0.0.1
Date: Mon, 02 Mar 2026 13:00:09 +0000
Message-ID: <495825.patch.1912385fb2ea@nixpkgs.nixlore.dev>
In-Reply-To: <495825@nixpkgs.nixlore.dev>
References: <495825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495825/commits/1912385fb2ea43102b185722673e282b3abdc11e
X-GitHub-Login: rafanochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xi/xinux-module-manager/package.nix       | 83 +++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/xi/xinux-module-manager/package.nix

diff --git a/pkgs/by-name/xi/xinux-module-manager/package.nix b/pkgs/by-name/xi/xinux-module-manager/package.nix
new file mode 100644
index 000000000000..77f7c984926e
--- /dev/null
+++ b/pkgs/by-name/xi/xinux-module-manager/package.nix
@@ -0,0 +1,83 @@
+{
+  pkgs,
+  lib,
+  appstream-glib,
+  polkit,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  git,
+  wrapGAppsHook4,
+  cargo,
+  rustc,
+  rustPlatform,
+  gdk-pixbuf,
+  glib,
+  gtk4,
+  libadwaita,
+  libxml2,
+  openssl,
+  vte-gtk4,
+  wayland,
+  adwaita-icon-theme,
+  desktop-file-utils,
+  fetchFromGitHub,
+}:
+pkgs.stdenv.mkDerivation (finalAttrs: {
+  pname = "xinux-module-manager";
+  version = "0.0.1";
+
+  src = fetchFromGitHub {
+    owner = "xinux-org";
+    repo = "module-manager";
+    tag = finalAttrs.version;
+    hash = "sha256-X6X1jeVTrhGatllrsFuEA5vISz/jGlBTfp6dzUllUkM=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-wwXIOsb1cw98TtbCE1qxc791cR9pb7aczOgAGPmvEkY=";
+
+  };
+
+  nativeBuildInputs = [
+    appstream-glib
+    polkit
+    gettext
+    desktop-file-utils
+    meson
+    ninja
+    pkg-config
+    git
+    wrapGAppsHook4
+    cargo
+    rustc
+  ]
+  ++ (with rustPlatform; [ cargoSetupHook ]);
+
+  buildInputs = [
+    gdk-pixbuf
+    glib
+    gtk4
+    libadwaita
+    libxml2
+    openssl
+    vte-gtk4
+    wayland
+    adwaita-icon-theme
+    desktop-file-utils
+  ];
+
+  meta = {
+    homepage = "https://github.com/xinux-org/module-manager";
+    mainProgram = "Module Manager";
+    description = "Application for configuring and managing Xinux modules on a Xinux system";
+    license = with lib.licenses; [ gpl3 ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      orzklv
+      bahrom04
+    ];
+  };
+})
