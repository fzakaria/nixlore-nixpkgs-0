From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/37] qt5.qtwebview: drop
Date: Wed, 14 Jan 2026 23:21:40 +0000
Message-ID: <480196.patch.037574333e98@nixpkgs.nixlore.dev>
In-Reply-To: <480196@nixpkgs.nixlore.dev>
References: <480196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196/commits/037574333e983c8446efc7eb6d2b55cdf44b8944
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-5/5.15/default.nix           |  1 -
 .../libraries/qt-5/modules/qtwebview.nix      | 23 -------------------
 pkgs/top-level/aliases.nix                    |  2 ++
 3 files changed, 2 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/development/libraries/qt-5/modules/qtwebview.nix

diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
index 2408c9607ab1..6bb41d3a21bd 100644
--- a/pkgs/development/libraries/qt-5/5.15/default.nix
+++ b/pkgs/development/libraries/qt-5/5.15/default.nix
@@ -334,7 +334,6 @@ let
       qtwebglplugin = callPackage ../modules/qtwebglplugin.nix { };
       qtwebkit = callPackage ../modules/qtwebkit.nix { };
       qtwebsockets = callPackage ../modules/qtwebsockets.nix { };
-      qtwebview = callPackage ../modules/qtwebview.nix { };
       qtx11extras = callPackage ../modules/qtx11extras.nix { };
       qtxmlpatterns = callPackage ../modules/qtxmlpatterns.nix { };
 
diff --git a/pkgs/development/libraries/qt-5/modules/qtwebview.nix b/pkgs/development/libraries/qt-5/modules/qtwebview.nix
deleted file mode 100644
index d9fa0e6fe25c..000000000000
--- a/pkgs/development/libraries/qt-5/modules/qtwebview.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  lib,
-  stdenv,
-  qtModule,
-  qtdeclarative,
-  qtwebengine,
-}:
-
-qtModule {
-  pname = "qtwebview";
-  propagatedBuildInputs = [
-    qtdeclarative
-    qtwebengine
-  ];
-  outputs = [
-    "out"
-    "dev"
-    "bin"
-  ];
-  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
-    NIX_LDFLAGS = "-framework CoreFoundation -framework WebKit";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 28c08e1c34e8..7b636efd9c3b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -195,6 +195,8 @@ let
       neochat # Added 2025-07-04
       itinerary # Added 2025-07-04
       libquotient # Added 2025-07-04
+      qtwebengine # Added 2026-01-15
+      qtwebview # Added 2026-04-03
       ;
 
     kexi = throw ""; # Added 2025-08-21
