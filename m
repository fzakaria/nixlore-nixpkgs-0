From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/90] qt6.{qtModule,qtbase}: enable structuredAttrs
Date: Sat, 07 Nov 2026 22:41:36 +0000
Message-ID: <584726.patch.6d30ce0c4dea@nixpkgs.nixlore.dev>
In-Reply-To: <584726@nixpkgs.nixlore.dev>
References: <584726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584726/commits/6d30ce0c4deaf76c686bdebbccb967c0d2eaf9ee
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qtbase/default.nix | 2 ++
 pkgs/development/libraries/qt-6/qtModule.nix               | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index 99c435cd0943..9531036b0881 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -374,6 +374,8 @@ stdenv.mkDerivation {
     inherit qtPluginPrefix qtQmlPrefix;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.qt.io/";
     description = "Cross-platform application framework for C++";
diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
index fe2257159dd7..ccc847be188f 100644
--- a/pkgs/development/libraries/qt-6/qtModule.nix
+++ b/pkgs/development/libraries/qt-6/qtModule.nix
@@ -63,6 +63,8 @@ stdenv.mkDerivation (
     separateDebugInfo = args.separateDebugInfo or true;
 
     dontWrapQtApps = args.dontWrapQtApps or true;
+
+    __structuredAttrs = true;
   }
 )
 // {
