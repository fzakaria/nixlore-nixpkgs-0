From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kontainer: refactor derivation
Date: Sun, 08 Mar 2026 12:57:54 +0000
Message-ID: <497896.patch.341e0ef130a7@nixpkgs.nixlore.dev>
In-Reply-To: <497896@nixpkgs.nixlore.dev>
References: <497896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497896/commits/341e0ef130a760271bb0b2e4a0a78a394fb80821
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes some nits which were skipped during the init PR.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
(cherry picked from commit a129410e5e6e0aa1687bb59090755cb4d2895002)
---
 pkgs/by-name/ko/kontainer/package.nix | 47 +++++++++++++--------------
 1 file changed, 23 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/ko/kontainer/package.nix b/pkgs/by-name/ko/kontainer/package.nix
index 97ed933356ce..d6cabdaf68f9 100644
--- a/pkgs/by-name/ko/kontainer/package.nix
+++ b/pkgs/by-name/ko/kontainer/package.nix
@@ -4,17 +4,17 @@
   fetchFromGitHub,
   cmake,
   ninja,
-  qt6,
   kdePackages,
   nix-update-script,
   git,
   distrobox,
-  ...
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "kontainer";
   version = "1.4.1";
 
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "DenysMb";
     repo = "Kontainer";
@@ -30,35 +30,33 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     ninja
-    kdePackages.extra-cmake-modules
-    qt6.wrapQtAppsHook
-  ];
-
-  qtWrapperArgs = [
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        distrobox
-      ]
-    }"
-  ];
+  ]
+  ++ (with kdePackages; [
+    extra-cmake-modules
+    wrapQtAppsHook
+  ]);
 
   buildInputs = [
-    qt6.qtbase
-    qt6.qtdeclarative
-    kdePackages.kirigami
-    kdePackages.kirigami-addons
-    kdePackages.ki18n
-    kdePackages.kcoreaddons
-    kdePackages.qqc2-desktop-style
-    kdePackages.kiconthemes
-    kdePackages.kio
     git
-  ];
+  ]
+  ++ (with kdePackages; [
+    qtbase
+    qtdeclarative
+    kirigami
+    kirigami-addons
+    ki18n
+    kcoreaddons
+    qqc2-desktop-style
+    kiconthemes
+    kio
+  ]);
+
+  qtWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ distrobox ]}" ];
 
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Manage Distrobox containers";
+    description = "Graphical management application for Distrobox containers";
     longDescription = ''
       Kontainer is a graphical user interface (GUI) application built with KDE Kirigami that provides a user-friendly way to manage Distrobox containers.
 
@@ -76,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       griffi-gh
+      sigmasquadron
     ];
     platforms = lib.platforms.linux;
   };
