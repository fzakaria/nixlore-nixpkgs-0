From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] televido: drop
Date: Thu, 03 Dec 2026 07:25:49 +0000
Message-ID: <596937.patch.8cecf2a5e138@nixpkgs.nixlore.dev>
In-Reply-To: <596937@nixpkgs.nixlore.dev>
References: <596937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596937/commits/8cecf2a5e13856cffc8a16e60d2419e5f254381b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream marked it as unmaintained on 2026-09-29

after fixing the build issue, trying to use any of the provided channels
results with a segfault

(cherry picked from commit b1fc8344f43f57802d828514debf7cfd52b69de3)
---
 pkgs/by-name/te/televido/package.nix | 66 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 66 deletions(-)
 delete mode 100644 pkgs/by-name/te/televido/package.nix

diff --git a/pkgs/by-name/te/televido/package.nix b/pkgs/by-name/te/televido/package.nix
deleted file mode 100644
index 5dc8490d45d9..000000000000
--- a/pkgs/by-name/te/televido/package.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  rustPlatform,
-  rustc,
-  cargo,
-  wrapGAppsHook4,
-  blueprint-compiler,
-  libadwaita,
-  desktop-file-utils,
-  openssl,
-  gst_all_1,
-  clapper-unwrapped,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "televido";
-  version = "0.5.0";
-
-  src = fetchFromGitHub {
-    owner = "d-k-bo";
-    repo = "televido";
-    tag = "v${version}";
-    hash = "sha256-9hoKX1fGjMOlvU3kNx4aLMV++k+nynDIK1UQRrw242k=";
-  };
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src;
-    hash = "sha256-D9gchFS5zrD1cttq/gveT7wY2Y/5hfiUrwBa7qHD9cs=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    rustPlatform.cargoSetupHook
-    rustc
-    cargo
-    wrapGAppsHook4
-    blueprint-compiler
-    openssl
-  ];
-
-  buildInputs = [
-    libadwaita
-    desktop-file-utils
-    clapper-unwrapped
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-bad
-  ];
-
-  meta = {
-    description = "Viewer for German-language public broadcasting live streams and archives";
-    homepage = "https://github.com/d-k-bo/televido";
-    license = lib.licenses.gpl3;
-    mainProgram = "televido";
-    maintainers = with lib.maintainers; [ seineeloquenz ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b2d4957a8fd2..e95a7bcbc7db 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2739,6 +2739,7 @@ mapAliases {
   telepathy-haze = throw "'telepathy-haze' has been removed due to being unmaintained and broken since 2023"; # Added 2025-11-04
   teleport_16 = throw "teleport 16 has been removed as it is EOL. Please upgrade to Teleport 17 or later"; # Added 2025-11-10
   teleport_17 = throw "teleport 17 has been removed as it is EOL. Please upgrade to Teleport 18"; # Added 2026-10-12
+  televido = throw "'televido' has been removed as it has been unmaintained upstream since 2026-09-29"; # Added 2026-12-02
   temporalite = throw "'temporalite' has been removed as it is obsolete and unmaintained, please use 'temporal-cli' instead (with `temporal server start-dev`)"; # Added 2025-06-26
   temurin-bin-23 = throw "Temurin 23 has been removed as it has reached its end of life"; # Added 2025-11-04
   temurin-bin-24 = throw "Temurin 24 has been removed as it has reached its end of life"; # Added 2025-10-04
