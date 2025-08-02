From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/59] kreport: drop
Date: Sat, 02 Aug 2025 07:02:27 +0000
Message-ID: <430298.patch.70628c4834ee@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/70628c4834ee05c2c631236e315e83e8d2cbbda5
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses old Qt5 things, unused otherwise.
---
 .../development/libraries/kreport/default.nix | 46 -------------------
 pkgs/top-level/qt5-packages.nix               |  2 -
 2 files changed, 48 deletions(-)
 delete mode 100644 pkgs/development/libraries/kreport/default.nix

diff --git a/pkgs/development/libraries/kreport/default.nix b/pkgs/development/libraries/kreport/default.nix
deleted file mode 100644
index ec2d52647523..000000000000
--- a/pkgs/development/libraries/kreport/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  mkDerivation,
-  lib,
-  fetchurl,
-  extra-cmake-modules,
-  qtdeclarative,
-  qtwebkit,
-  kconfig,
-  kcoreaddons,
-  kwidgetsaddons,
-  kguiaddons,
-  kproperty,
-  marble,
-  python3,
-}:
-
-mkDerivation rec {
-  pname = "kreport";
-  version = "3.2.0";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/${pname}/src/${pname}-${version}.tar.xz";
-    sha256 = "1mycsvkz5rphi9df2i4ch4ykvprd4m76acsdzs3zis2ljrqnsw92";
-  };
-
-  nativeBuildInputs = [ extra-cmake-modules ];
-
-  buildInputs = [
-    qtdeclarative
-    qtwebkit
-    kconfig
-    kcoreaddons
-    kwidgetsaddons
-    kguiaddons
-    kproperty
-    marble
-    python3
-  ];
-
-  meta = with lib; {
-    description = "Framework for creation and generation of reports in multiple formats";
-    license = licenses.lgpl2;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ zraexy ];
-  };
-}
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index f7364604ea29..826a465dade5 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -166,8 +166,6 @@ makeScopeWithSplicing' {
 
         kpeoplevcard = callPackage ../development/libraries/kpeoplevcard { };
 
-        kreport = callPackage ../development/libraries/kreport { };
-
         kquickimageedit = callPackage ../development/libraries/kquickimageedit/0.3.0.nix { };
 
         kuserfeedback = callPackage ../development/libraries/kuserfeedback { };
