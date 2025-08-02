From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/59] plasma-pass: drop
Date: Sat, 02 Aug 2025 07:02:36 +0000
Message-ID: <430298.patch.1bcecd979433@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/1bcecd979433810a6eff8950dec0203f9d6ab3aa
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not ported to Plasma 6.
---
 pkgs/tools/security/plasma-pass/default.nix | 49 ---------------------
 pkgs/top-level/aliases.nix                  |  1 +
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 1 insertion(+), 51 deletions(-)
 delete mode 100644 pkgs/tools/security/plasma-pass/default.nix

diff --git a/pkgs/tools/security/plasma-pass/default.nix b/pkgs/tools/security/plasma-pass/default.nix
deleted file mode 100644
index 5ab24a28b7ce..000000000000
--- a/pkgs/tools/security/plasma-pass/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  mkDerivation,
-  lib,
-  fetchFromGitLab,
-  cmake,
-  extra-cmake-modules,
-  ki18n,
-  kitemmodels,
-  oath-toolkit,
-  qgpgme,
-  plasma-framework,
-  qt5,
-}:
-
-mkDerivation rec {
-  pname = "plasma-pass";
-  version = "1.2.2";
-
-  src = fetchFromGitLab {
-    domain = "invent.kde.org";
-    owner = "plasma";
-    repo = "plasma-pass";
-    sha256 = "sha256-fEYH3cvDZzEKpYqkTVqxxh3rhV75af8dZUHxQq8fPNg=";
-    rev = "v${version}";
-  };
-
-  buildInputs = [
-    ki18n
-    kitemmodels
-    oath-toolkit
-    qgpgme
-    plasma-framework
-    qt5.qtbase
-    qt5.qtdeclarative
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-  ];
-
-  meta = with lib; {
-    description = "Plasma applet to access passwords from pass, the standard UNIX password manager";
-    homepage = "https://invent.kde.org/plasma/plasma-pass";
-    license = licenses.lgpl21Plus;
-    maintainers = with maintainers; [ matthiasbeyer ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e4ef54826899..2e442e625a5a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1686,6 +1686,7 @@ mapAliases {
   pivxd = throw "pivxd has been removed as it was marked as broken"; # Added 2024-07-15
 
   plasma-applet-volumewin7mixer = throw "'plasma-applet-volumewin7mixer' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
+  plasma-pass = throw "'plasma-pass' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   PlistCpp = plistcpp; # Added 2024-01-05
   pocket-updater-utility = pupdate; # Added 2024-01-25
   polipo = throw "'polipo' has been removed as it is unmaintained upstream"; # Added 2025-05-18
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7f1bdb5be245..cc400a75ea13 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14689,8 +14689,6 @@ with pkgs;
 
   plasma-theme-switcher = libsForQt5.callPackage ../applications/misc/plasma-theme-switcher { };
 
-  plasma-pass = libsForQt5.callPackage ../tools/security/plasma-pass { };
-
   inherit
     (callPackages ../applications/misc/redshift {
       inherit (python3Packages)
