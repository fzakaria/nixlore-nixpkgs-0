From: "Mike cm" <mikecmcleod@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] textadept: format
Date: Wed, 12 Aug 2026 17:13:34 +0000
Message-ID: <551954.patch.ad05f7b50bfc@nixpkgs.nixlore.dev>
In-Reply-To: <551954@nixpkgs.nixlore.dev>
References: <551954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551954/commits/ad05f7b50bfc7aabf6f2581461a1fadc86b2765f
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/textadept/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/textadept/package.nix b/pkgs/by-name/te/textadept/package.nix
index 7ce9e7e1cf29..92aac4b099fd 100644
--- a/pkgs/by-name/te/textadept/package.nix
+++ b/pkgs/by-name/te/textadept/package.nix
@@ -5,7 +5,7 @@
   fetchurl,
   cmake,
   withQt ? true,
-  qt6, 
+  qt6,
   withCurses ? false,
   ncurses,
 }:
@@ -20,7 +20,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-vpBmDcnaHdpYZIfcy482G4NGor+64Dh1tzryb8JJ+c8=";
   };
 
-  nativeBuildInputs = [ cmake ] ++ lib.optionals withQt [ qt6.wrapQtAppsHook  qt6.qt5compat ];
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ lib.optionals withQt [
+    qt6.wrapQtAppsHook
+    qt6.qt5compat
+  ];
 
   buildInputs = lib.optionals withQt [ qt6.qtbase ] ++ lib.optionals withCurses ncurses;
 
