From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wayvr-dashboard: drop in favor of wayvr
Date: Fri, 09 Jan 2026 22:38:58 +0000
Message-ID: <478553.patch.636bf545e3c9@nixpkgs.nixlore.dev>
In-Reply-To: <478553@nixpkgs.nixlore.dev>
References: <478553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478553/commits/636bf545e3c95f8a95b8e23b2bad2c2a2726b862
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/wa/wayvr-dashboard/package.nix | 83 ---------------------
 pkgs/top-level/aliases.nix                  |  1 +
 2 files changed, 1 insertion(+), 83 deletions(-)
 delete mode 100644 pkgs/by-name/wa/wayvr-dashboard/package.nix

diff --git a/pkgs/by-name/wa/wayvr-dashboard/package.nix b/pkgs/by-name/wa/wayvr-dashboard/package.nix
deleted file mode 100644
index ba67b89c900f..000000000000
--- a/pkgs/by-name/wa/wayvr-dashboard/package.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-# SPDX-FileCopyrightText: 2025 Hana Kretzer <hanakretzer@gmail.com>
-#
-# SPDX-License-Identifier: MIT
-{
-  alsa-lib,
-  cargo-tauri,
-  fetchFromGitHub,
-  fetchNpmDeps,
-  gdk-pixbuf,
-  glib,
-  lib,
-  librsvg,
-  nodejs,
-  npmHooks,
-  openssl,
-  pkg-config,
-  pulseaudio,
-  rustPlatform,
-  webkitgtk_4_1,
-  wrapGAppsHook4,
-}:
-rustPlatform.buildRustPackage rec {
-  pname = "wayvr-dashboard";
-  version = "0.3.5";
-
-  src = fetchFromGitHub {
-    owner = "olekolek1000";
-    repo = "wayvr-dashboard";
-    tag = version;
-    hash = "sha256-C23O9EFOpGwamJuKjluBAMFF7YaNDqd61JVDkWyoy+E=";
-  };
-
-  cargoHash = "sha256-aljJ+N47rFSMAxdW4plqhHggLYHD+sJNUCcG/tWzUxU=";
-
-  npmDeps = fetchNpmDeps {
-    inherit src;
-    hash = "sha256-kyb4xzBkNTCIzOEUTuPeESDOAqfWseoouUkZjqI/NhQ=";
-  };
-
-  nativeBuildInputs = [
-    cargo-tauri.hook
-    nodejs
-    npmHooks.npmConfigHook
-    pkg-config
-    wrapGAppsHook4
-  ];
-
-  buildInputs = [
-    alsa-lib
-    gdk-pixbuf
-    glib
-    librsvg
-    openssl
-    webkitgtk_4_1
-  ];
-
-  preBuild = ''
-    # using sass-embedded fails at executing node_modules/sass-embedded-linux-x64/dart-sass/src/dart
-    rm -r node_modules/sass-embedded*
-  '';
-
-  postInstall = ''
-    gappsWrapperArgs+=(
-      --prefix PATH : "${lib.makeBinPath [ pulseaudio ]}}"
-    )
-    install -Dm644 wayvr-dashboard.svg $out/share/icons/hicolor/scalable/apps/wayvr-dashboard.svg
-  '';
-
-  cargoRoot = "src-tauri";
-  buildAndTestSubdir = cargoRoot;
-
-  meta = {
-    description = "Work-in-progress overlay application for launching various applications and games directly into a VR desktop environment";
-    homepage = "https://github.com/olekolek1000/wayvr-dashboard";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      nanoyaki
-      Scrumplex
-    ];
-    platforms = lib.platforms.linux;
-    mainProgram = "wayvr-dashboard";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d4f5aad043eb..67754dcf108c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1738,6 +1738,7 @@ mapAliases {
   wasm-strip = throw "'wasm-strip' has been removed due to upstream deprecation. Use 'wabt' instead."; # Added 2025-11-06
   wavebox = throw "'wavebox' has been removed due to lack of maintenance in nixpkgs"; # Added 2025-06-24
   wavm = throw "wavm has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-10
+  wayvr-dashboard = throw "'wayvr-dashboard' and 'wlx-overlay-s' have been merged into a single application. Please switch to 'wayvr'"; # Added 2026-01-09
   wcurl = throw "'wcurl' has been removed due to being bundled with 'curl'"; # Added 2025-07-04
   wdomirror = throw "'wdomirror' has been removed as it is unmaintained upstream, Consider using 'wl-mirror' instead"; # Added 2025-09-04
   webfontkitgenerator = webfont-bundler; # Added 2025-07-27
