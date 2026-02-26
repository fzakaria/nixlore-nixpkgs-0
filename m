From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paper-plane: drop
Date: Thu, 26 Feb 2026 11:09:14 +0000
Message-ID: <494336.patch.85735bd15a61@nixpkgs.nixlore.dev>
In-Reply-To: <494336@nixpkgs.nixlore.dev>
References: <494336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494336/commits/85735bd15a61ff37ae98371892e3921d5e4a1741
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paper-plane/package.nix | 136 ------------------------
 pkgs/top-level/aliases.nix              |   1 +
 2 files changed, 1 insertion(+), 136 deletions(-)
 delete mode 100644 pkgs/by-name/pa/paper-plane/package.nix

diff --git a/pkgs/by-name/pa/paper-plane/package.nix b/pkgs/by-name/pa/paper-plane/package.nix
deleted file mode 100644
index c817c0f70e86..000000000000
--- a/pkgs/by-name/pa/paper-plane/package.nix
+++ /dev/null
@@ -1,136 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  gtk4,
-  libadwaita,
-  tdlib,
-  rlottie,
-  rustPlatform,
-  meson,
-  ninja,
-  pkg-config,
-  rustc,
-  cargo,
-  desktop-file-utils,
-  blueprint-compiler,
-  libxml2,
-  libshumate,
-  gst_all_1,
-  buildPackages,
-}:
-
-let
-  pname = "paper-plane";
-  version = "0.1.0-beta.5";
-
-  src = fetchFromGitHub {
-    owner = "paper-plane-developers";
-    repo = "paper-plane";
-    tag = "v${version}";
-    hash = "sha256-qcAHxNnF980BHMqLF86M06YQnEN5L/8nkyrX6HQjpBA=";
-  };
-
-  # Paper Plane requires a patch to the gtk4, but may be removed later
-  # https://github.com/paper-plane-developers/paper-plane/tree/main?tab=readme-ov-file#prerequisites
-  gtk4-paperplane = gtk4.overrideAttrs (prev: {
-    patches = (prev.patches or [ ]) ++ [ "${src}/build-aux/gtk-reversed-list.patch" ];
-  });
-  wrapPaperPlaneHook = buildPackages.wrapGAppsHook3.override {
-    gtk3 = gtk4-paperplane;
-  };
-  # libadwaita has gtk4 in propagatedBuildInputs so it must be overrided
-  # to avoid linking two libraries, while libshumate doesn't
-  libadwaita-paperplane = libadwaita.override {
-    gtk4 = gtk4-paperplane;
-  };
-  tdlib-paperplane = tdlib.overrideAttrs (prev: {
-    pname = "tdlib-paperplane";
-    version = "1.8.19";
-    src = fetchFromGitHub {
-      owner = "tdlib";
-      repo = "td";
-      rev = "2589c3fd46925f5d57e4ec79233cd1bd0f5d0c09";
-      hash = "sha256-mbhxuJjrV3nC8Ja7N0WWF9ByHovJLmoLLuuzoU4khjU=";
-    };
-    postPatch = ''
-      substituteInPlace CMakeLists.txt \
-        --replace-fail "cmake_minimum_required(VERSION 3.0.2 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10)"
-      substituteInPlace td/generate/tl-parser/CMakeLists.txt \
-        --replace-fail "cmake_minimum_required(VERSION 3.0 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10)"
-    '';
-  });
-  rlottie-paperplane = rlottie.overrideAttrs (prev: {
-    pname = "rlottie-paperplane";
-    version = "0-unstable-2022-09-14";
-    src = fetchFromGitHub {
-      owner = "paper-plane-developers";
-      repo = "rlottie";
-      rev = "1dd47cec7eb8e1f657f02dce9c497ae60f7cf8c5";
-      hash = "sha256-OIKnDikuJuRIR9Jvl1PnUA9UAV09EmgGdDTeWoVi7jk=";
-    };
-    patches = [ ];
-    env.NIX_CFLAGS_COMPILE = prev.env.NIX_CFLAGS_COMPILE + " -Wno-error";
-  });
-in
-stdenv.mkDerivation {
-  inherit pname version src;
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src;
-    hash = "sha256-QEX7w8eMV7DJFONjq23o8eCV+lliugS0pcdufFhcZrM=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    rustPlatform.cargoSetupHook
-    rustPlatform.bindgenHook
-    rustc
-    cargo
-    wrapPaperPlaneHook
-    desktop-file-utils
-    blueprint-compiler
-    libxml2.bin
-  ];
-
-  buildInputs = [
-    libshumate
-    libadwaita-paperplane
-    tdlib-paperplane
-    rlottie-paperplane
-    gst_all_1.gstreamer
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-  ];
-
-  mesonFlags = [
-    # The API ID and hash provided here are for use with Paper Plane only.
-    # Redistribution of the key in Nixpkgs has been explicitly permitted
-    # by Paper Plane developers. Please do not use it in other projects.
-    "-Dtg_api_id=22303002"
-    "-Dtg_api_hash=3cc0969992690f032197e6609b296599"
-  ];
-
-  # Workaround for the gettext-sys issue
-  # https://github.com/Koka/gettext-rs/issues/114
-  env.NIX_CFLAGS_COMPILE = lib.optionalString (
-    stdenv.cc.isClang && lib.versionAtLeast stdenv.cc.version "16"
-  ) "-Wno-error=incompatible-function-pointer-types";
-
-  meta = {
-    homepage = "https://github.com/paper-plane-developers/paper-plane";
-    description = "Chat over Telegram on a modern and elegant client";
-    longDescription = ''
-      Paper Plane is an alternative Telegram client. It uses libadwaita
-      for its user interface and strives to meet the design principles
-      of the GNOME desktop.
-    '';
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ aleksana ];
-    mainProgram = "paper-plane";
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a90d6aafe0a0..1cff76599d2e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1504,6 +1504,7 @@ mapAliases {
   pal = throw "pal has been removed, as it was broken"; # Added 2025-08-25
   pam_pgsql = pam-pgsql; # Added 2025-12-16
   pangolin = throw "pangolin has been removed due to lack of maintenance"; # Added 2025-11-17
+  paper-plane = throw "'paper-plane' has been removed as it is unmaintained upstream and depends on vulnerable tdlib version."; # Added 2026-02-26
   paperless-ng = throw "'paperless-ng' has been renamed to/replaced by 'paperless-ngx'"; # Converted to throw 2025-10-27
   parcellite = throw "'parcellite' was remove due to lack of maintenance and relying on gtk2"; # Added 2025-10-03
   patchelfStable = throw "'patchelfStable' has been renamed to/replaced by 'patchelf'"; # Converted to throw 2025-10-27
