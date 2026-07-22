From: "Samiser" <github@me.samiser.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hyprmagnifier: remove
Date: Wed, 22 Jul 2026 10:05:49 +0000
Message-ID: <544497.patch.0717381b1415@nixpkgs.nixlore.dev>
In-Reply-To: <544497@nixpkgs.nixlore.dev>
References: <544497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544497/commits/0717381b1415c9490bcd48cbd52503637ea4932d
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprmagnifier/package.nix | 60 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 2 files changed, 1 insertion(+), 60 deletions(-)
 delete mode 100644 pkgs/by-name/hy/hyprmagnifier/package.nix

diff --git a/pkgs/by-name/hy/hyprmagnifier/package.nix b/pkgs/by-name/hy/hyprmagnifier/package.nix
deleted file mode 100644
index 48042f069a6c..000000000000
--- a/pkgs/by-name/hy/hyprmagnifier/package.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  wayland,
-  wayland-protocols,
-  wayland-scanner,
-  hyprwayland-scanner,
-  libxkbcommon,
-  pango,
-  libjpeg,
-  hyprutils,
-  nix-update-script,
-}:
-
-stdenv.mkDerivation {
-  pname = "hyprmagnifier";
-  version = "0.0.1-unstable-2025-05-16";
-
-  src = fetchFromGitHub {
-    owner = "st0rmbtw";
-    repo = "hyprmagnifier";
-    rev = "ce05ed35a1a7f9df976be7ee604d291ddad9c91c";
-    hash = "sha256-vsQnL3R7lPKsUlDQKXirWMj/3qI377g7PkKlN+eVDTI=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    hyprwayland-scanner
-  ];
-
-  buildInputs = [
-    wayland
-    wayland-protocols
-    wayland-scanner
-    hyprwayland-scanner
-    libxkbcommon
-    pango
-    libjpeg
-    hyprutils
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "wlroots-compatible Wayland magnifier that does not suck";
-    homepage = "https://github.com/st0rmbtw/hyprmagnifier";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      matthewcroughan
-    ];
-    mainProgram = "hyprmagnifier";
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index cedd0218e0ee..4810f50f723a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1055,6 +1055,7 @@ mapAliases {
   hydra_unstable = throw "'hydra_unstable' has been renamed to/replaced by 'hydra'"; # Converted to throw 2025-10-27
   hydraAntLogger = warnAlias "'hydraAntLogger' has been renamed to 'hydra-ant-logger'" hydra-ant-logger; # Added 2026-02-08
   hyprfreeze = warnAlias "'hyprfreeze' has been renamed to 'wl-freeze'" wl-freeze; # Added 2026-04-10
+  hyprmagnifier = throw "'hyprmagnifier' has been removed as it was unmaintained, consider using 'hyprmag' instead"; # Added 2026-07-22
   hyprpanel = throw "'hyprpanel' has been archived, consider using 'wayle' instead"; # Added 2026-07-21
   i3-gaps = throw "'i3-gaps' has been renamed to/replaced by 'i3'"; # Converted to throw 2025-10-27
   i3lock-pixeled = throw "'i3lock-pixeled' has been unmaintained for several years now."; # Converted to throw 2026-01-24
