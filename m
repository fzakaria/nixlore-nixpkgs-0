From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtbase: move qmodule.pri to $dev too
Date: Sun, 18 Jan 2026 14:49:26 +0000
Message-ID: <481338.patch.9b92f35d31fc@nixpkgs.nixlore.dev>
In-Reply-To: <481338@nixpkgs.nixlore.dev>
References: <481338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481338/commits/9b92f35d31fc32e733393ed5abe8d4dd1d6191ca
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This file retains a reference to `pkg-config`, and hence should be part
of the `$dev` output.
---
 pkgs/development/libraries/qt-6/modules/qtbase/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index eb0564226cbf..f4f94d606bd4 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -316,6 +316,7 @@ stdenv.mkDerivation rec {
 
   postFixup = ''
     moveToOutput      "mkspecs/modules" "$dev"
+    moveToOutput      "mkspecs/qmodule.pri" "$dev"
     fixQtModulePaths  "$dev/mkspecs/modules"
     fixQtBuiltinPaths "$out" '*.pr?'
   ''
