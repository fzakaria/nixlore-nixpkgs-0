From: "Mike cm" <mikecmcleod@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] textadept: update qt5 -> qt6
Date: Fri, 21 Aug 2026 20:10:42 +0000
Message-ID: <555186.patch.cf8c31922556@nixpkgs.nixlore.dev>
In-Reply-To: <555186@nixpkgs.nixlore.dev>
References: <555186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555186/commits/cf8c31922556c86ef22040a587726d3b7412495d
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/textadept/package.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/textadept/package.nix b/pkgs/by-name/te/textadept/package.nix
index ef71798e3ab8..672c0235cb04 100644
--- a/pkgs/by-name/te/textadept/package.nix
+++ b/pkgs/by-name/te/textadept/package.nix
@@ -5,7 +5,7 @@
   fetchurl,
   cmake,
   withQt ? true,
-  libsForQt5,
+  qt6,
   withCurses ? false,
   ncurses,
 }:
@@ -20,9 +20,19 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-vpBmDcnaHdpYZIfcy482G4NGor+64Dh1tzryb8JJ+c8=";
   };
 
-  nativeBuildInputs = [ cmake ] ++ lib.optionals withQt [ libsForQt5.wrapQtAppsHook ];
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ lib.optionals withQt [
+    qt6.wrapQtAppsHook
+  ];
 
-  buildInputs = lib.optionals withQt [ libsForQt5.qtbase ] ++ lib.optionals withCurses ncurses;
+  buildInputs =
+    lib.optionals withQt [
+      qt6.qtbase
+      qt6.qt5compat
+    ]
+    ++ lib.optionals withCurses ncurses;
 
   cmakeFlags =
     lib.optional withQt [ "-DQT=ON" ]
@@ -51,6 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
       raskin
       mirrexagon
       arcuru
+      mikecm
     ];
     platforms = lib.platforms.linux;
     mainProgram = "textadept";
