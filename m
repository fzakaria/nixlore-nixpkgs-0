From: "rafanochi" <zawkindev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] xeonitte: init at 0.0.3
Date: Mon, 02 Mar 2026 13:00:08 +0000
Message-ID: <495825.patch.1ba3b17cc875@nixpkgs.nixlore.dev>
In-Reply-To: <495825@nixpkgs.nixlore.dev>
References: <495825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495825/commits/1ba3b17cc87583ff94f6685901d5a7d2da0a37e7
X-GitHub-Login: rafanochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/by-name/xe/xeonitte/package.nix

Co-authored-by: bahrom04 <116780481+bahrom04@users.noreply.github.com>

Update pkgs/by-name/xe/xeonitte/package.nix

Co-authored-by: bahrom04 <116780481+bahrom04@users.noreply.github.com>

fix: format code
---
 .../xe/xeonitte/convertyml/convertyml.sh      |   4 +
 .../xe/xeonitte/convertyml/default.nix        |  13 +++
 pkgs/by-name/xe/xeonitte/package.nix          | 110 ++++++++++++++++++
 3 files changed, 127 insertions(+)
 create mode 100644 pkgs/by-name/xe/xeonitte/convertyml/convertyml.sh
 create mode 100644 pkgs/by-name/xe/xeonitte/convertyml/default.nix
 create mode 100644 pkgs/by-name/xe/xeonitte/package.nix

diff --git a/pkgs/by-name/xe/xeonitte/convertyml/convertyml.sh b/pkgs/by-name/xe/xeonitte/convertyml/convertyml.sh
new file mode 100644
index 000000000000..705994f9c246
--- /dev/null
+++ b/pkgs/by-name/xe/xeonitte/convertyml/convertyml.sh
@@ -0,0 +1,4 @@
+#!/usr/bin/env bash
+export INPUT="$1"
+export OUTPUT="$2"
+sed 's/_("\(.*\)")/"\1"/g; s/gettext("\(.*\)")/"\1"/g' $INPUT > $OUTPUT
diff --git a/pkgs/by-name/xe/xeonitte/convertyml/default.nix b/pkgs/by-name/xe/xeonitte/convertyml/default.nix
new file mode 100644
index 000000000000..2270056293c4
--- /dev/null
+++ b/pkgs/by-name/xe/xeonitte/convertyml/default.nix
@@ -0,0 +1,13 @@
+{
+  stdenv,
+}:
+
+stdenv.mkDerivation {
+  name = "convertyml";
+  src = [ ./. ];
+  installPhase = ''
+    mkdir -p $out/bin
+    cp $src/convertyml.sh $out/bin/convertyml
+    chmod +x $out/bin/convertyml
+  '';
+}
diff --git a/pkgs/by-name/xe/xeonitte/package.nix b/pkgs/by-name/xe/xeonitte/package.nix
new file mode 100644
index 000000000000..0e42b7e854e4
--- /dev/null
+++ b/pkgs/by-name/xe/xeonitte/package.nix
@@ -0,0 +1,110 @@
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
+  callPackage,
+  parted,
+  vte-gtk4,
+  appstream-glib,
+  gettext,
+  git,
+  libgweather,
+  rust-analyzer,
+  clippy,
+}:
+
+let
+  convertyml = (callPackage ./convertyml/default.nix { });
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xeonitte";
+  version = "0.0.3";
+
+  src = fetchFromGitHub {
+    owner = "xinux-org";
+    repo = "xeonitte";
+    tag = finalAttrs.version;
+    hash = "sha256-VY3WmsgCiVQyLo7DqjCq8A/GwRjAnImyedbaILgbNIw=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-8Cdg/xiaQnG3PGG5+XCgiCWrjEuGpzngt+KDiH/0A4I=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    appstream-glib
+    cargo
+    rust-analyzer
+    clippy
+    convertyml
+    desktop-file-utils
+    gettext
+    git
+    meson
+    ninja
+    pkg-config
+    polkit
+    rustc
+    rustPlatform.cargoSetupHook
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    polkit
+    desktop-file-utils
+    gdk-pixbuf
+    glib
+    gnome-desktop
+    adwaita-icon-theme
+    gtk4
+    libadwaita
+    libgweather
+    openssl
+    parted
+    rustPlatform.bindgenHook
+    vte-gtk4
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
+    homepage = "https://github.com/xinux-org/xeonitte";
+    mainProgram = "Xeonitte";
+    description = "A graphical installer for Xinux";
+    license = with lib.licenses; [ gpl3 ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      orzklv
+      bahrom04
+    ];
+  };
+})
