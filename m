From: "rafanochi" <zawkindev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] e-imzo-manager: 1.1.0 -> 1.2.0
Date: Mon, 02 Mar 2026 13:00:10 +0000
Message-ID: <495825.patch.7218ed98c6fd@nixpkgs.nixlore.dev>
In-Reply-To: <495825@nixpkgs.nixlore.dev>
References: <495825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495825/commits/7218ed98c6fd8ed181e579d8b45d6d9a8a01f276
X-GitHub-Login: rafanochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../e-imzo-manager/e-imzo-manager/package.nix | 87 +++++++++++++++++++
 1 file changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/e-/e-imzo-manager/e-imzo-manager/package.nix

diff --git a/pkgs/by-name/e-/e-imzo-manager/e-imzo-manager/package.nix b/pkgs/by-name/e-/e-imzo-manager/e-imzo-manager/package.nix
new file mode 100644
index 000000000000..e0f05cd3cbac
--- /dev/null
+++ b/pkgs/by-name/e-/e-imzo-manager/e-imzo-manager/package.nix
@@ -0,0 +1,87 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cargo,
+  desktop-file-utils,
+  gnome-desktop,
+  meson,
+  ninja,
+  pkg-config,
+  polkit,
+  rustc,
+  rustPlatform,
+  wrapGAppsHook4,
+  gdk-pixbuf,
+  glib,
+  adwaita-icon-theme,
+  gtk4,
+  libadwaita,
+  openssl,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "e-imzo-manager";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "xinux-org";
+    repo = "e-imzo-manager";
+    tag = finalAttrs.version;
+    hash = "sha256-LX13zdwjlV99NziEP7PoJH8yxPV1gVQQH/L0VkuRLD4=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-qnwAJ0gRzIxEkkDeNqiYMB+Dvth4MugUIe9sv7c46/E=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    cargo
+    rustPlatform.cargoSetupHook
+    rustc
+    desktop-file-utils
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gdk-pixbuf
+    glib
+    gnome-desktop
+    adwaita-icon-theme
+    gtk4
+    libadwaita
+    openssl
+    rustPlatform.bindgenHook
+    polkit
+  ];
+
+  propagatedUserEnvPkgs = [ polkit ];
+
+  postInstall = ''
+    gappsWrapperArgs+=(
+      --suffix PATH : ${lib.makeBinPath finalAttrs.propagatedUserEnvPkgs}
+    )
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/xinux-org/e-imzo-manager";
+    mainProgram = "E-IMZO-Manager";
+    description = "GTK application for managing E-IMZO keys";
+    license = with lib.licenses; [ agpl3Plus ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      orzklv
+      shakhzodkudratov
+      bahrom04
+      bemeritus
+    ];
+  };
+})
