From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] bitbox: use qt5 instead of libsForQt5.qt5
Date: Fri, 05 Jun 2026 02:05:45 +0000
Message-ID: <528188.patch.3c9c38f12e48@nixpkgs.nixlore.dev>
In-Reply-To: <528188@nixpkgs.nixlore.dev>
References: <528188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528188/commits/3c9c38f12e489bdc869039e572908a1ef5de5a85
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitbox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bitbox/package.nix b/pkgs/by-name/bi/bitbox/package.nix
index 8d21de6126c6..630125e4d72b 100644
--- a/pkgs/by-name/bi/bitbox/package.nix
+++ b/pkgs/by-name/bi/bitbox/package.nix
@@ -6,7 +6,7 @@
   buildNpmPackage,
   clang,
   go,
-  libsForQt5,
+  qt5,
   qt6,
   udevCheckHook,
 }:
@@ -16,7 +16,7 @@ let
   # it from Qt 5.
   rcc = runCommand "rcc" { } ''
     mkdir -p $out/bin
-    cp ${lib.getExe' libsForQt5.qt5.qtbase.dev "rcc"} $out/bin
+    cp ${lib.getExe' qt5.qtbase.dev "rcc"} $out/bin
   '';
 in
 stdenv.mkDerivation rec {
