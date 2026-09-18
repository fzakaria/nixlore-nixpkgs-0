From: "Anne Jan Brouwer" <brouwer@annejan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] qtpass: point QT_TOOL.lrelease.binary at qttools
Date: Fri, 18 Sep 2026 22:13:46 +0000
Message-ID: <564728.patch.021a107a4d0d@nixpkgs.nixlore.dev>
In-Reply-To: <564728@nixpkgs.nixlore.dev>
References: <564728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564728/commits/021a107a4d0d7783892044e5cc622dd74480a6eb
X-GitHub-Login: annejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CONFIG += lrelease finds lrelease through qtPrepareTool, which ignores
QMAKE_LRELEASE and only honours QT_TOOL.lrelease.binary, so the build
still ran qtbase's bin/lrelease, which does not exist in nixpkgs.
---
 pkgs/by-name/qt/qtpass/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qt/qtpass/package.nix b/pkgs/by-name/qt/qtpass/package.nix
index 9a8dad288945..7ebad9e3f1e1 100644
--- a/pkgs/by-name/qt/qtpass/package.nix
+++ b/pkgs/by-name/qt/qtpass/package.nix
@@ -45,9 +45,11 @@ stdenv.mkDerivation (finalAttrs: {
   ]);
 
   qmakeFlags = [
-    # qtpass.pri expects lrelease/lupdate next to qmake ($$[QT_INSTALL_BINS]);
-    # in nixpkgs they live in qttools, and the build runs both.
-    "QMAKE_LRELEASE=${lib.getDev qt6Packages.qttools}/bin/lrelease"
+    # lrelease/lupdate live in qttools, not next to qmake. CONFIG += lrelease
+    # resolves the tool through qtPrepareTool, which only honours
+    # QT_TOOL.lrelease.binary (see https://github.com/NixOS/nixpkgs/issues/214765);
+    # QMAKE_LUPDATE covers qtpass.pri's lupdate.
+    "QT_TOOL.lrelease.binary=${lib.getDev qt6Packages.qttools}/bin/lrelease"
     "QMAKE_LUPDATE=${lib.getDev qt6Packages.qttools}/bin/lupdate"
   ];
 
