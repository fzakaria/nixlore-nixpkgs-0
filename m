From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isoimagewriter: drop
Date: Tue, 25 Nov 2025 17:23:10 +0000
Message-ID: <464993.patch.976e71d34dd9@nixpkgs.nixlore.dev>
In-Reply-To: <464993@nixpkgs.nixlore.dev>
References: <464993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464993/commits/976e71d34dd9c21812886a688a6bfd2630f8c7f3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/isoimagewriter/default.nix | 48 ----------------------
 pkgs/top-level/aliases.nix                 |  1 +
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 50 deletions(-)
 delete mode 100644 pkgs/tools/misc/isoimagewriter/default.nix

diff --git a/pkgs/tools/misc/isoimagewriter/default.nix b/pkgs/tools/misc/isoimagewriter/default.nix
deleted file mode 100644
index b26629065cca..000000000000
--- a/pkgs/tools/misc/isoimagewriter/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  mkDerivation,
-  fetchurl,
-  cmake,
-  extra-cmake-modules,
-  wrapQtAppsHook,
-  karchive,
-  kcoreaddons,
-  kcrash,
-  kiconthemes,
-  kwidgetsaddons,
-  solid,
-  qgpgme,
-}:
-mkDerivation rec {
-  pname = "isoimagewriter";
-  version = "1.0.0";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/isoimagewriter/${version}/isoimagewriter-${version}.tar.xz";
-    hash = "sha256-ppAiMD7Bvra3tPDWjlnkGZ08mGh2fLnrI8bdGZngal0=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    karchive
-    kcoreaddons
-    kcrash
-    kiconthemes
-    kwidgetsaddons
-    solid
-    qgpgme
-  ];
-
-  meta = {
-    description = "Program to write hybrid ISO files onto USB disks";
-    homepage = "https://invent.kde.org/utilities/isoimagewriter";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ k900 ];
-    mainProgram = "isoimagewriter";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4c04fe4c3211..bb570b85bf2e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -62,6 +62,7 @@ let
       grantleetheme
       incidenceeditor
       index
+      isoimagewriter
       juk
       kaccounts-integration
       kaccounts-providers
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ca849c74bb63..69fa8240b3ce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7544,8 +7544,6 @@ with pkgs;
     '';
   });
 
-  isoimagewriter = libsForQt5.callPackage ../tools/misc/isoimagewriter { };
-
   isso = callPackage ../servers/isso {
     nodejs = nodejs_20;
   };
