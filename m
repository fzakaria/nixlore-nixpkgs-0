From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "undmg: use shared zlib build"
Date: Fri, 27 Feb 2026 22:33:36 +0000
Message-ID: <495005.patch.af3768aa2ed3@nixpkgs.nixlore.dev>
In-Reply-To: <495005@nixpkgs.nixlore.dev>
References: <495005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495005/commits/af3768aa2ed3c6d84f599e54d00c0ddcde319b4d
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 5bf2c0f2a229ec6163539271a61660d113560a66.

This override breaks eval on staging due to using `static` argument
removed in <https://github.com/NixOS/nixpkgs/pull/490608>.

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/un/undmg/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/un/undmg/package.nix b/pkgs/by-name/un/undmg/package.nix
index 480d49f62588..868062c3dde2 100644
--- a/pkgs/by-name/un/undmg/package.nix
+++ b/pkgs/by-name/un/undmg/package.nix
@@ -9,9 +9,6 @@
   pkg-config,
 }:
 
-let
-  zlib' = zlib.override { static = false; };
-in
 stdenv.mkDerivation {
   pname = "undmg";
   version = "1.1.0-unstable-2024-08-02";
@@ -26,7 +23,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
-    zlib'
+    zlib
     bzip2
     lzfse
     xz
