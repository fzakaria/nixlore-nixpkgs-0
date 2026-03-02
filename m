From: "user" <email@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] software-center: init at 0.1.2
Date: Mon, 02 Mar 2026 13:00:07 +0000
Message-ID: <495825.patch.e0373207550e@nixpkgs.nixlore.dev>
In-Reply-To: <495825@nixpkgs.nixlore.dev>
References: <495825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495825/commits/e0373207550eaea6f00f2f5b05276315ff27feb4
X-GitHub-Login: rafanochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

software-center: init at 0.1.2

remove `?`

remove `with pkgs`

resolve comments

fix: format the file
---
 .../software-center/nixos-appstream-data.nix  |  31 ++++++
 pkgs/by-name/so/software-center/package.nix   | 104 ++++++++++++++++++
 2 files changed, 135 insertions(+)
 create mode 100644 pkgs/by-name/so/software-center/nixos-appstream-data.nix
 create mode 100644 pkgs/by-name/so/software-center/package.nix

diff --git a/pkgs/by-name/so/software-center/nixos-appstream-data.nix b/pkgs/by-name/so/software-center/nixos-appstream-data.nix
new file mode 100644
index 000000000000..8e82d6873369
--- /dev/null
+++ b/pkgs/by-name/so/software-center/nixos-appstream-data.nix
@@ -0,0 +1,31 @@
+{
+  set ? "all",
+  stdenv,
+  fetchFromGitHub,
+  appstream,
+}:
+stdenv.mkDerivation {
+  pname = "nixos-appstream-data";
+  version = "0.0.1";
+
+  buildInputs = [
+    appstream
+  ];
+
+  src = fetchFromGitHub {
+    owner = "korfuri";
+    repo = "nixos-appstream-data";
+    rev = "flake";
+    hash = "sha256-XE7gr+zU3N4SHPAhsgk8cVAFp1iBg+Lxxp3y4dUF1vE=";
+  };
+
+  installPhase = ''
+    runHook	preInstall
+    ./build.sh	${set}
+    mkdir	-p	$out/share/app-info/{icons/nixos,xmls}
+    cp	dest/*.gz	$out/share/app-info/xmls/
+    cp	-r	dest/icons/64x64	$out/share/app-info/icons/nixos/
+    cp	-r	dest/icons/128x128	$out/share/app-info/icons/nixos/
+    runHook	postInstall
+  '';
+}
diff --git a/pkgs/by-name/so/software-center/package.nix b/pkgs/by-name/so/software-center/package.nix
new file mode 100644
index 000000000000..7ad512df294c
--- /dev/null
+++ b/pkgs/by-name/so/software-center/package.nix
@@ -0,0 +1,104 @@
+{
+  pkgs,
+  stdenv,
+  lib,
+  desktop-file-utils,
+  gdk-pixbuf,
+  gtk4,
+  gtksourceview5,
+  libadwaita,
+  meson,
+  ninja,
+  openssl,
+  pkg-config,
+  polkit,
+  wrapGAppsHook4,
+  rustPlatform,
+  fetchFromGitHub,
+  callPackage,
+  appstream-glib,
+  gettext,
+  git,
+  glib,
+  libxml2,
+  wayland,
+  adwaita-icon-theme,
+  cargo,
+  rustc,
+
+}:
+let
+  nixos-appstream-data = callPackage ./nixos-appstream-data.nix { };
+in
+stdenv.mkDerivation (finalAttrs: rec {
+  pname = "software-center";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "xinux-org";
+    repo = "software-center";
+    tag = version;
+    hash = "sha256-KwdctGfzR2H8GbAL7OWizM2Y6afoQEJKjuffUS1mmnI=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-QIV/X6zfZUKmMSnu6KdTCLiEWMm2zApPqQobs8QEsAk=";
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
+    rustPlatform.cargoSetupHook
+  ];
+
+  buildInputs = [
+    gdk-pixbuf
+    glib
+    gtk4
+    gtksourceview5
+    libadwaita
+    libxml2
+    openssl
+    wayland
+    adwaita-icon-theme
+    desktop-file-utils
+    nixos-appstream-data
+  ];
+
+  patchPhase = ''
+    substituteInPlace ./src/lib.rs \
+        --replace "/usr/share/app-info" "${nixos-appstream-data}/share/app-info"
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/nix-software-center --prefix PATH : '${
+      lib.makeBinPath [
+        pkgs.gnome-console
+        pkgs.gtk3 # provides gtk-launch
+        pkgs.sqlite
+      ]
+    }'
+  '';
+
+  meta = {
+    homepage = "https://github.com/xinux-org/software-center";
+    mainProgram = "Software Center";
+    description = "A simple gtk4/libadwaita software center to easily install and manage nix packages";
+    license = with lib.licenses; [ gpl3 ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      orzklv
+      bahrom04
+    ];
+  };
+})
