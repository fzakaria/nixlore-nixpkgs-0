From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] pigz: drop `util-linux` from `buildInputs`
Date: Thu, 04 Jun 2026 20:17:34 +0000
Message-ID: <528109.patch.e67ecb4b3d7a@nixpkgs.nixlore.dev>
In-Reply-To: <528109@nixpkgs.nixlore.dev>
References: <528109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528109/commits/e67ecb4b3d7a4a49cad5fea9f432cd28ecb210c0
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pigz/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pigz/package.nix b/pkgs/by-name/pi/pigz/package.nix
index 7d0b5d81e9ab..41fdee7f9496 100644
--- a/pkgs/by-name/pi/pigz/package.nix
+++ b/pkgs/by-name/pi/pigz/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   zlib,
-  util-linux,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -27,9 +26,10 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
-  buildInputs = [ zlib ] ++ lib.optional stdenv.hostPlatform.isLinux util-linux;
-
   makeFlags = [ "CC=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc" ];
+  buildInputs = [
+    zlib
+  ];
 
   doCheck = stdenv.hostPlatform.isLinux;
   checkTarget = "tests";
