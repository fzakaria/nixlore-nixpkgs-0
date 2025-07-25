From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtalarm: 2.5.1 -> 3.0.0
Date: Fri, 25 Jul 2025 12:43:06 +0000
Message-ID: <428305.patch.72b75c0e7624@nixpkgs.nixlore.dev>
In-Reply-To: <428305@nixpkgs.nixlore.dev>
References: <428305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428305/commits/72b75c0e7624ea80805506b5baa2348c9d95c1a7
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qt/qtalarm/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/qt/qtalarm/package.nix b/pkgs/by-name/qt/qtalarm/package.nix
index f4f078e64dc9..e2d5d08587ee 100644
--- a/pkgs/by-name/qt/qtalarm/package.nix
+++ b/pkgs/by-name/qt/qtalarm/package.nix
@@ -2,8 +2,8 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  libsForQt5,
-  qt5,
+  kdePackages,
+  qt6,
   makeDesktopItem,
   nix-update-script,
   copyDesktopItems,
@@ -11,18 +11,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qtalarm";
-  version = "2.5.1";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "CountMurphy";
     repo = "QTalarm";
     tag = finalAttrs.version;
-    hash = "sha256-87w5YFQ9olLnCfPF04jOnIMn1NtE2M2n5WZX4e69UGU=";
+    hash = "sha256-lliVj9OaddkQgSzJ8F6A06V/seRnDqGJkxj4cKoDdyo=";
   };
 
   buildInputs = [
-    libsForQt5.qtbase
-    libsForQt5.qtmultimedia
+    kdePackages.qtbase
+    kdePackages.qtmultimedia
   ];
 
   installPhase = ''
@@ -47,8 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   nativeBuildInputs = [
-    qt5.wrapQtAppsHook
-    qt5.qmake
+    qt6.wrapQtAppsHook
+    qt6.qmake
     copyDesktopItems
   ];
 
