From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] desktop-postflop: drop
Date: Sun, 07 Jun 2026 22:46:33 +0000
Message-ID: <529295.patch.17cd1f1e60b7@nixpkgs.nixlore.dev>
In-Reply-To: <529295@nixpkgs.nixlore.dev>
References: <529295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529295/commits/17cd1f1e60b7b8b26c93d12f2aa98730ac659c3f
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is dependent on webkitgtk 4.0 and libsoup 2.4 via Tauri v1,
and has been marked broken since October 2025. It has been unmaintained
upstream since the author started developing a similar product for a
business in October 2023. It is extremely unlikely this will work in
Nixpkgs again, so we get rid of it.
---
 pkgs/by-name/de/desktop-postflop/package.nix | 85 --------------------
 pkgs/top-level/aliases.nix                   |  1 +
 2 files changed, 1 insertion(+), 85 deletions(-)
 delete mode 100644 pkgs/by-name/de/desktop-postflop/package.nix

diff --git a/pkgs/by-name/de/desktop-postflop/package.nix b/pkgs/by-name/de/desktop-postflop/package.nix
deleted file mode 100644
index a3eec5bbb07d..000000000000
--- a/pkgs/by-name/de/desktop-postflop/package.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  buildNpmPackage,
-  fetchFromGitHub,
-  copyDesktopItems,
-  makeDesktopItem,
-  pkg-config,
-  gtk3,
-  libsoup_2_4,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "desktop-postflop";
-  version = "0.2.7";
-
-  src = fetchFromGitHub {
-    owner = "b-inary";
-    repo = "desktop-postflop";
-    rev = "v${version}";
-    hash = "sha256-pOPxNHM4mseIuyyWNoU0l+dGvfURH0+9+rmzRIF0I5s=";
-  };
-
-  npmDist = buildNpmPackage {
-    name = "${pname}-${version}-dist";
-    inherit src;
-
-    npmDepsHash = "sha256-HWZLicyKL2FHDjZQj9/CRwVi+uc/jHmVNxtlDuclf7s=";
-
-    installPhase = ''
-      mkdir -p $out
-      cp -r dist/* $out
-    '';
-  };
-
-  sourceRoot = "${src.name}/src-tauri";
-
-  cargoHash = "sha256-pMvh2Rr+rMe0nMB9yRDrGatrS36+VM7os0eeBR31oCM=";
-
-  postPatch = ''
-    substituteInPlace tauri.conf.json \
-        --replace "../dist" "${npmDist}"
-  '';
-
-  # postflop-solver requires unstable rust features
-  env.RUSTC_BOOTSTRAP = 1;
-
-  nativeBuildInputs = [
-    copyDesktopItems
-    pkg-config
-  ];
-
-  buildInputs = [
-    gtk3
-    libsoup_2_4
-    # webkitgtk_4_0
-  ];
-
-  postInstall = ''
-    install -Dm644 ${src}/public/favicon.png $out/share/icons/hicolor/128x128/apps/desktop-postflop.png
-  '';
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "desktop-postflop";
-      exec = "desktop-postflop";
-      icon = "desktop-postflop";
-      desktopName = "Desktop Postflop";
-      comment = meta.description;
-      categories = [ "Utility" ];
-      terminal = false;
-    })
-  ];
-
-  meta = {
-    # webkitgtk_4_0 was removed
-    broken = true;
-    changelog = "https://github.com/b-inary/desktop-postflop/releases/tag/${src.rev}";
-    description = "Free, open-source GTO solver for Texas hold'em poker";
-    homepage = "https://github.com/b-inary/desktop-postflop";
-    license = lib.licenses.agpl3Plus;
-    mainProgram = "desktop-postflop";
-    maintainers = with lib.maintainers; [ tomasajt ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e048b8ad382d..9fddc9782561 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -623,6 +623,7 @@ mapAliases {
   degit-rs = throw "'degit-rs' has been removed because it is unmaintained upstream and has vulnerable dependencies."; # Added 2025-07-11
   deltachat-cursed = throw "'deltachat-cursed' has been renamed to/replaced by 'arcanechat-tui'"; # Converted to throw 2025-10-27
   deltatouch = throw "'deltatouch' has been removed as it depended on qt5 webengine which reached EOL"; # Added 2026-04-25
+  desktop-postflop = throw "'desktop-postflop' has been removed as it has been unmaintained upstream since October 2023 and depended on webkitgtk 4.0"; # Added 2026-06-07
   devdocs-desktop = throw "'devdocs-desktop' has been removed as it is unmaintained upstream and vendors insecure dependencies"; # Added 2025-06-11
   dfilemanager = throw "'dfilemanager' has been dropped as it was unmaintained"; # Added 2025-06-03
   discord-screenaudio = throw "discord-screenaudio has been removed because it was archived upstream. Use vesktop instead."; # added 2025-11-29
