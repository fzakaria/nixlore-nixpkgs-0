From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/59] lightly-boehs: drop
Date: Sat, 02 Aug 2025 07:02:30 +0000
Message-ID: <430298.patch.f164d0957817@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/f164d0957817033e61638ab5822ec9bebf4ca878
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not ported to Plasma 6.
---
 pkgs/data/themes/lightly-boehs/default.nix | 44 ----------------------
 pkgs/top-level/aliases.nix                 |  1 +
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 46 deletions(-)
 delete mode 100644 pkgs/data/themes/lightly-boehs/default.nix

diff --git a/pkgs/data/themes/lightly-boehs/default.nix b/pkgs/data/themes/lightly-boehs/default.nix
deleted file mode 100644
index 145b7a22037d..000000000000
--- a/pkgs/data/themes/lightly-boehs/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  mkDerivation,
-  lib,
-  kdecoration,
-  fetchFromGitHub,
-  cmake,
-  extra-cmake-modules,
-  plasma-workspace,
-  qtbase,
-  qt5,
-}:
-
-mkDerivation {
-  pname = "lightly-boehs";
-  version = "0.4.1";
-
-  src = fetchFromGitHub {
-    owner = "boehs";
-    repo = "Lightly";
-    rev = "1a831f7ff19ce93c04489faec74e389a216fdf11";
-    sha256 = "Icw+xVmuCB59ltyZJKyIeHI/yGfM2SbPrVzTVLqHWd4=";
-  };
-
-  buildInputs = [
-    kdecoration
-    plasma-workspace
-    qtbase
-    qt5.qtx11extras
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-  ];
-
-  meta = with lib; {
-    description = "Fork of the Lightly breeze theme style that aims to be visually modern and minimalistic";
-    mainProgram = "lightly-settings5";
-    homepage = "https://github.com/boehs/Lightly";
-    license = licenses.gpl2Plus;
-    maintainers = [ maintainers.hikari ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 86be9646e305..55bee8a74ee4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1071,6 +1071,7 @@ mapAliases {
   libgadu = throw "'libgadu' has been removed as upstream is unmaintained and has no dependents or maintainers in Nixpkgs"; # Added 2025-05-17
   libgcrypt_1_8 = throw "'libgcrypt_1_8' is end-of-life. Consider using 'libgcrypt' instead"; # Added 2025-01-05
   libgda = lib.warnOnInstantiate "‘libgda’ has been renamed to ‘libgda5’" libgda5; # Added 2025-01-21
+  lightly-boehs = throw "'lightly-boehs' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   libgme = game-music-emu; # Added 2022-07-20
   libgnome-keyring3 = libgnome-keyring; # Added 2024-06-22
   libgpgerror = throw "'libgpgerror' has been renamed to/replaced by 'libgpg-error'"; # Converted to throw 2024-10-17
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 71760a537d25..1056256dc7a9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11259,8 +11259,6 @@ with pkgs;
 
   lightly-qt = libsForQt5.callPackage ../data/themes/lightly-qt { };
 
-  lightly-boehs = libsForQt5.callPackage ../data/themes/lightly-boehs { };
-
   # ltunifi and solaar both provide udev rules but solaar's rules are more
   # up-to-date so we simply use that instead of having to maintain our own rules
   logitech-udev-rules = solaar.udev;
