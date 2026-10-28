From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] hyprland-qtutils: remove
Date: Wed, 28 Oct 2026 11:13:04 +0000
Message-ID: <580006.patch.869020e71eca@nixpkgs.nixlore.dev>
In-Reply-To: <580006@nixpkgs.nixlore.dev>
References: <580006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580006/commits/869020e71eca8c64eb0fb15d5d665b871b1156b4
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland-qtutils/package.nix | 64 --------------------
 pkgs/top-level/aliases.nix                   |  1 +
 2 files changed, 1 insertion(+), 64 deletions(-)
 delete mode 100644 pkgs/by-name/hy/hyprland-qtutils/package.nix

diff --git a/pkgs/by-name/hy/hyprland-qtutils/package.nix b/pkgs/by-name/hy/hyprland-qtutils/package.nix
deleted file mode 100644
index 6b01abe566c9..000000000000
--- a/pkgs/by-name/hy/hyprland-qtutils/package.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  gcc16Stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  pkg-config,
-  hyprutils,
-  hyprland-qt-support,
-  pciutils,
-  qt6,
-}:
-let
-  inherit (lib.strings) makeBinPath;
-in
-gcc16Stdenv.mkDerivation (finalAttrs: {
-  pname = "hyprland-qtutils";
-  version = "0.1.5";
-
-  src = fetchFromGitHub {
-    owner = "hyprwm";
-    repo = "hyprland-qtutils";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-bTYedtQFqqVBAh42scgX7+S3O6XKLnT6FTC6rpmyCCc=";
-  };
-
-  patches = [
-    # this should be removed in the next release
-    (fetchpatch {
-      name = "Fix build with Qt 6.10";
-      url = "https://github.com/hyprwm/hyprland-qtutils/commit/5ffdfc13ed03df1dae5084468d935f0a3f2c9a4c.patch";
-      hash = "sha256-5nVj4AFJpmazX9o9tQD6mzBW9KtRYov4yRbGpUwFcgc=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    qt6.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    hyprutils
-    hyprland-qt-support
-    qt6.qtbase
-    qt6.qtsvg
-    qt6.qtwayland
-  ];
-
-  preFixup = ''
-    qtWrapperArgs+=(--prefix PATH : "${makeBinPath [ pciutils ]}")
-  '';
-
-  cmakeBuildType = "RelWithDebInfo";
-  separateDebugInfo = true;
-
-  meta = {
-    description = "Hyprland QT/qml utility apps";
-    homepage = "https://github.com/hyprwm/hyprland-qtutils";
-    license = lib.licenses.bsd3;
-    teams = [ lib.teams.hyprland ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 11fe44b7a72b..4b0ef54a2cf4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1251,6 +1251,7 @@ mapAliases {
   hydraAntLogger = warnAlias "'hydraAntLogger' has been renamed to 'hydra-ant-logger'" hydra-ant-logger; # Added 2026-02-08
   hyena = throw "'hyena' has been removed, as it is archived upstream and relies on gtk2"; # Added 2026-07-28
   hyprfreeze = warnAlias "'hyprfreeze' has been renamed to 'wl-freeze'" wl-freeze; # Added 2026-04-10
+  hyprland-qtutils = throw "'hyprland-qtutils' has been removed, as it is archived upstream. Its successor 'hyprland-guiutils' is already on Hyprland's PATH"; # Added 2026-10-28
   hyprmagnifier = throw "'hyprmagnifier' has been removed as it was unmaintained, consider using 'hyprmag' instead"; # Added 2026-07-22
   hyprpanel = throw "'hyprpanel' has been archived, consider using 'wayle' instead"; # Added 2026-07-21
   i3-gaps = throw "'i3-gaps' has been renamed to/replaced by 'i3'"; # Converted to throw 2025-10-27
