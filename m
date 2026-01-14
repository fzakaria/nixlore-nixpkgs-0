From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.mahotas: prefer meta.broken over disabled by platform
Date: Wed, 14 Jan 2026 11:34:18 +0000
Message-ID: <480015.patch.77fead6e388b@nixpkgs.nixlore.dev>
In-Reply-To: <480015@nixpkgs.nixlore.dev>
References: <480015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480015/commits/77fead6e388b7a73facdebd0470f5c8990528a4f
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mahotas/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mahotas/default.nix b/pkgs/development/python-modules/mahotas/default.nix
index f993c7a61b00..9d0aa801707e 100644
--- a/pkgs/development/python-modules/mahotas/default.nix
+++ b/pkgs/development/python-modules/mahotas/default.nix
@@ -49,10 +49,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "mahotas" ];
 
-  disabled = stdenv.hostPlatform.isi686; # Failing tests
-
   meta = {
-    broken = (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
+    broken =
+      (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64)
+      # Failing tests
+      || stdenv.hostPlatform.isi686;
     description = "Computer vision package based on numpy";
     homepage = "https://mahotas.readthedocs.io/";
     maintainers = with lib.maintainers; [ luispedro ];
