From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rustdesk: drop
Date: Tue, 27 Oct 2026 22:43:37 +0000
Message-ID: <579827.patch.68decc298aaf@nixpkgs.nixlore.dev>
In-Reply-To: <579827@nixpkgs.nixlore.dev>
References: <579827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579827/commits/68decc298aafd267849d27d645fa4e89044de0ad
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ru/rustdesk/make-build-reproducible.patch |  13 --
 pkgs/by-name/ru/rustdesk/package.nix          | 158 ------------------
 2 files changed, 171 deletions(-)
 delete mode 100644 pkgs/by-name/ru/rustdesk/make-build-reproducible.patch
 delete mode 100644 pkgs/by-name/ru/rustdesk/package.nix

diff --git a/pkgs/by-name/ru/rustdesk/make-build-reproducible.patch b/pkgs/by-name/ru/rustdesk/make-build-reproducible.patch
deleted file mode 100644
index 15cde84b25f7..000000000000
--- a/pkgs/by-name/ru/rustdesk/make-build-reproducible.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/libs/hbb_common/src/lib.rs b/libs/hbb_common/src/lib.rs
-index 15ef310..f3ac940 100644
---- a/libs/hbb_common/src/lib.rs
-+++ b/libs/hbb_common/src/lib.rs
-@@ -218,7 +218,7 @@ pub fn gen_version() {
-         }
-     }
-     // generate build date
--    let build_date = format!("{}", chrono::Local::now().format("%Y-%m-%d %H:%M"));
-+    let build_date = "1970-01-01 00:00";
-     file.write_all(
-         format!("#[allow(dead_code)]\npub const BUILD_DATE: &str = \"{build_date}\";\n").as_bytes(),
-     )
diff --git a/pkgs/by-name/ru/rustdesk/package.nix b/pkgs/by-name/ru/rustdesk/package.nix
deleted file mode 100644
index 78f5129adaba..000000000000
--- a/pkgs/by-name/ru/rustdesk/package.nix
+++ /dev/null
@@ -1,158 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  wrapGAppsHook3,
-  atk,
-  bzip2,
-  cairo,
-  dbus,
-  gdk-pixbuf,
-  glib,
-  gst_all_1,
-  gtk3,
-  libayatana-appindicator,
-  libgit2,
-  libpulseaudio,
-  libsodium,
-  libxtst,
-  libvpx,
-  libyuv,
-  libopus,
-  libaom,
-  libxkbcommon,
-  libsciter,
-  xdotool,
-  openssl,
-  pam,
-  pango,
-  perl,
-  zlib,
-  zstd,
-  stdenv,
-  alsa-lib,
-  makeDesktopItem,
-  copyDesktopItems,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "rustdesk";
-  version = "1.5.0";
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "rustdesk";
-    repo = "rustdesk";
-    tag = finalAttrs.version;
-    fetchSubmodules = true;
-    hash = "sha256-1xa7X+swBIb8Lz3c6m8SeNZAiJWNCUpw+UbdSsMkeSk=";
-  };
-
-  cargoHash = "sha256-Ym4USlB1NJO0bm0cr2l/yZhoUBfxtd2uTkkjrR7iD3o=";
-
-  patches = [
-    ./make-build-reproducible.patch
-  ];
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "rustdesk";
-      exec = finalAttrs.meta.mainProgram;
-      icon = "rustdesk";
-      desktopName = "RustDesk";
-      comment = finalAttrs.meta.description;
-      genericName = "Remote Desktop";
-      categories = [ "Network" ];
-      mimeTypes = [ "x-scheme-handler/rustdesk" ];
-    })
-  ];
-
-  nativeBuildInputs = [
-    copyDesktopItems
-    perl
-    pkg-config
-    rustPlatform.bindgenHook
-    wrapGAppsHook3
-  ];
-
-  buildFeatures = lib.optionals stdenv.hostPlatform.isLinux [ "linux-pkg-config" ];
-
-  # Checks require an active X server
-  doCheck = false;
-
-  buildInputs = [
-    atk
-    bzip2
-    cairo
-    dbus
-    gdk-pixbuf
-    glib
-    gst_all_1.gst-plugins-base
-    gst_all_1.gstreamer
-    gtk3
-    libgit2
-    libpulseaudio
-    libsodium
-    libxtst
-    libvpx
-    libyuv
-    libopus
-    libaom
-    libxkbcommon
-    openssl
-    pam
-    pango
-    zlib
-    zstd
-  ]
-
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    alsa-lib
-    xdotool
-  ];
-
-  postPatch = ''
-    sed -e '1i #include <cstdint>' -i $cargoDepsCopy/*/webm-1.1.0/src/sys/libwebm/mkvparser/mkvparser.cc
-    sed -e '1i #include <cstdint>' -i $cargoDepsCopy/*/webm-sys-1.0.4/libwebm/mkvparser/mkvparser.cc
-  '';
-
-  # Add static ui resources and libsciter to same folder as binary so that it
-  # can find them.
-  postInstall = ''
-    mkdir -p $out/{share/src,lib/rustdesk}
-
-    # .so needs to be next to the executable
-    mv $out/bin/rustdesk $out/lib/rustdesk
-    ${lib.optionalString stdenv.hostPlatform.isLinux "ln -s ${libsciter}/lib/libsciter-gtk.so $out/lib/rustdesk"}
-
-    makeWrapper $out/lib/rustdesk/rustdesk $out/bin/rustdesk \
-      --chdir "$out/share"
-
-    cp -a $src/src/ui $out/share/src
-
-    install -Dm0644 $src/res/logo.svg $out/share/icons/hicolor/scalable/apps/rustdesk.svg
-  '';
-
-  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    patchelf --add-rpath "${libayatana-appindicator}/lib" "$out/lib/rustdesk/rustdesk"
-  '';
-
-  env = {
-    SODIUM_USE_PKG_CONFIG = true;
-    ZSTD_SYS_USE_PKG_CONFIG = true;
-  };
-
-  meta = {
-    description = "Virtual / remote desktop infrastructure for everyone! Open source TeamViewer / Citrix alternative";
-    homepage = "https://rustdesk.com";
-    changelog = "https://github.com/rustdesk/rustdesk/releases/tag/${finalAttrs.version}";
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [
-      ocfox
-      leixb
-    ];
-    mainProgram = "rustdesk";
-    badPlatforms = lib.platforms.darwin;
-  };
-})
