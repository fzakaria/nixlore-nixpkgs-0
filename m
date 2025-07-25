From: "FineFindus" <FineFindus@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hieroglyphic: remove package
Date: Fri, 25 Jul 2025 18:31:20 +0000
Message-ID: <428414.patch.2b69c1cd5411@nixpkgs.nixlore.dev>
In-Reply-To: <428414@nixpkgs.nixlore.dev>
References: <428414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428414/commits/2b69c1cd54116b7d47895f0353f99278e66ff343
X-GitHub-Login: FineFindus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes the package, as the version in nixpkgs is outdated by a year.
---
 pkgs/by-name/hi/hieroglyphic/package.nix | 72 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 2 files changed, 1 insertion(+), 72 deletions(-)
 delete mode 100644 pkgs/by-name/hi/hieroglyphic/package.nix

diff --git a/pkgs/by-name/hi/hieroglyphic/package.nix b/pkgs/by-name/hi/hieroglyphic/package.nix
deleted file mode 100644
index 30f9c112e53d..000000000000
--- a/pkgs/by-name/hi/hieroglyphic/package.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  cargo,
-  rustc,
-  meson,
-  ninja,
-  pkg-config,
-  wrapGAppsHook4,
-  desktop-file-utils,
-  glib,
-  gtk4,
-  libadwaita,
-  gettext,
-  appstream,
-  nix-update-script,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "hieroglyphic";
-  version = "1.1.0";
-
-  src = fetchFromGitHub {
-    owner = "FineFindus";
-    repo = "Hieroglyphic";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-8UUFatJwtxqumhHd0aiPk6nKsaaF/jIIqMFxXye0X8U=";
-  };
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) pname version src;
-    hash = "sha256-JHlvSo5wl0G9yF9KIwFXILu7T0Pv6f6JC0Q90wfuD94=";
-  };
-
-  nativeBuildInputs = [
-    rustPlatform.cargoSetupHook
-    cargo
-    rustc
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook4
-    desktop-file-utils
-    appstream
-  ];
-
-  buildInputs = [
-    glib
-    gtk4
-    libadwaita
-  ];
-
-  # needed for darwin
-  env.GETTEXT_DIR = "${gettext}";
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    changelog = "https://github.com/FineFindus/Hieroglyphic/releases/tag/v${finalAttrs.version}";
-    description = "Tool based on detexify for finding LaTeX symbols from drawings";
-    homepage = "https://apps.gnome.org/en/Hieroglyphic/";
-    license = lib.licenses.gpl3Only;
-    mainProgram = "hieroglyphic";
-    maintainers = with lib.maintainers; [ tomasajt ];
-    teams = [ lib.teams.gnome-circle ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 18301d2969b1..c9ec9662abc7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -911,6 +911,7 @@ mapAliases {
   hawknl = throw "'hawknl' has been removed as it was unmaintained and the upstream unavailable"; # Added 2025-05-07
   HentaiAtHome = hentai-at-home; # Added 2024-06-12
   hll2390dw-cups = throw "The hll2390dw-cups package was dropped since it was unmaintained."; # Added 2024-06-21
+  hieroglyphic = throw "'hieroglyphic' has been removed because its packageing was severly out of date"; # Added 2025-07-25
   hoarder = throw "'hoarder' has been renamed to 'karakeep'"; # Added 2025-04-21
   hmetis = throw "'hmetis' has been removed as it was unmaintained and the upstream was unavailable"; # Added 2025-05-05
   hop-cli = throw "hop-cli has been removed as the service has been shut-down"; # Added 2024-08-13
