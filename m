From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] undmg: use shared zlib build
Date: Tue, 24 Feb 2026 15:48:11 +0000
Message-ID: <493695.patch.5bf2c0f2a229@nixpkgs.nixlore.dev>
In-Reply-To: <493695@nixpkgs.nixlore.dev>
References: <493695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493695/commits/5bf2c0f2a229ec6163539271a61660d113560a66
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/undmg/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/undmg/package.nix b/pkgs/by-name/un/undmg/package.nix
index 868062c3dde2..480d49f62588 100644
--- a/pkgs/by-name/un/undmg/package.nix
+++ b/pkgs/by-name/un/undmg/package.nix
@@ -9,6 +9,9 @@
   pkg-config,
 }:
 
+let
+  zlib' = zlib.override { static = false; };
+in
 stdenv.mkDerivation {
   pname = "undmg";
   version = "1.1.0-unstable-2024-08-02";
@@ -23,7 +26,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
-    zlib
+    zlib'
     bzip2
     lzfse
     xz
