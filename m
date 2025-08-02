From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/59] lightly-qt: drop
Date: Sat, 02 Aug 2025 07:02:31 +0000
Message-ID: <430298.patch.d9cdfc5a8275@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/d9cdfc5a8275750d0ade6df1c75d801b83a1533d
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not ported to Plasma 6.
---
 pkgs/data/themes/lightly-qt/default.nix | 44 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 pkgs/top-level/all-packages.nix         |  2 --
 3 files changed, 1 insertion(+), 46 deletions(-)
 delete mode 100644 pkgs/data/themes/lightly-qt/default.nix

diff --git a/pkgs/data/themes/lightly-qt/default.nix b/pkgs/data/themes/lightly-qt/default.nix
deleted file mode 100644
index 6b6729c9cbb7..000000000000
--- a/pkgs/data/themes/lightly-qt/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  mkDerivation,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  extra-cmake-modules,
-  kdecoration,
-  plasma-workspace,
-  qtbase,
-  qt5,
-}:
-
-mkDerivation rec {
-  pname = "lightly-qt";
-  version = "0.4.1";
-
-  src = fetchFromGitHub {
-    owner = "Luwx";
-    repo = "Lightly";
-    rev = "v${version}";
-    sha256 = "0qkjzgjplgwczhk6959iah4ilvazpprv7yb809jy75kkp1jw8mwk";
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
-    description = "Fork of breeze theme style that aims to be visually modern and minimalistic";
-    mainProgram = "lightly-settings5";
-    homepage = "https://github.com/Luwx/Lightly";
-    license = licenses.gpl2Plus;
-    maintainers = [ maintainers.pwoelfel ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 55bee8a74ee4..87c2f4fcd3ae 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1072,6 +1072,7 @@ mapAliases {
   libgcrypt_1_8 = throw "'libgcrypt_1_8' is end-of-life. Consider using 'libgcrypt' instead"; # Added 2025-01-05
   libgda = lib.warnOnInstantiate "‘libgda’ has been renamed to ‘libgda5’" libgda5; # Added 2025-01-21
   lightly-boehs = throw "'lightly-boehs' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
+  lightly-qt = throw "'lightly-qt' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   libgme = game-music-emu; # Added 2022-07-20
   libgnome-keyring3 = libgnome-keyring; # Added 2024-06-22
   libgpgerror = throw "'libgpgerror' has been renamed to/replaced by 'libgpg-error'"; # Converted to throw 2024-10-17
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1056256dc7a9..adc750bec6ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11257,8 +11257,6 @@ with pkgs;
     ;
   liberation_ttf = liberation_ttf_v2;
 
-  lightly-qt = libsForQt5.callPackage ../data/themes/lightly-qt { };
-
   # ltunifi and solaar both provide udev rules but solaar's rules are more
   # up-to-date so we simply use that instead of having to maintain our own rules
   logitech-udev-rules = solaar.udev;
