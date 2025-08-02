From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/59] kde2-decoration: drop
Date: Sat, 02 Aug 2025 07:02:25 +0000
Message-ID: <430298.patch.12f2b218ffe9@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/12f2b218ffe9bef18ad6bccf3dfc2241ea053be2
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not ported to Plasma 6.
---
 pkgs/data/themes/kde2/default.nix | 46 -------------------------------
 pkgs/top-level/qt5-packages.nix   |  2 --
 2 files changed, 48 deletions(-)
 delete mode 100644 pkgs/data/themes/kde2/default.nix

diff --git a/pkgs/data/themes/kde2/default.nix b/pkgs/data/themes/kde2/default.nix
deleted file mode 100644
index 4eab64997811..000000000000
--- a/pkgs/data/themes/kde2/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  mkDerivation,
-  cmake,
-  extra-cmake-modules,
-  qtbase,
-  kcoreaddons,
-  kdecoration,
-}:
-
-mkDerivation rec {
-  pname = "kde2-decoration";
-  version = "1.1";
-
-  src = fetchFromGitHub {
-    owner = "repos-holder";
-    repo = "kdecoration2-kde2";
-    rev = version;
-    sha256 = "y2q1j36EURJc7k1huqhEH1Z82PnVSKlfx20bpQWY28c=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-  ];
-
-  buildInputs = [
-    qtbase
-    kcoreaddons
-    kdecoration
-  ];
-
-  meta = with lib; {
-    description = "KDE 2 window decoration ported to Plasma 5";
-    homepage = "https://github.com/repos-holder/kdecoration2-kde2";
-    license = licenses.bsd2;
-    platforms = platforms.linux;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index 1624ace0a2c0..f7364604ea29 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -150,8 +150,6 @@ makeScopeWithSplicing' {
 
         kdb = callPackage ../development/libraries/kdb { };
 
-        kde2-decoration = callPackage ../data/themes/kde2 { };
-
         kcolorpicker = callPackage ../development/libraries/kcolorpicker { };
 
         kdiagram = callPackage ../development/libraries/kdiagram { };
