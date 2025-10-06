From: "Joonas Rautiola" <joonas@rautiola.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libp11: 0.4.13 -> 0.4.16
Date: Mon, 06 Oct 2025 09:49:15 +0000
Message-ID: <449069.patch.8941d341952a@nixpkgs.nixlore.dev>
In-Reply-To: <449069@nixpkgs.nixlore.dev>
References: <449069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449069/commits/8941d341952a39ab13c45f316309a03fc7d15247
X-GitHub-Login: joinemm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/OpenSC/libp11/compare/libp11-0.4.13...libp11-0.4.16
---
 pkgs/by-name/li/libp11/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libp11/package.nix b/pkgs/by-name/li/libp11/package.nix
index 4b12b2bda7dc..2197dedebac3 100644
--- a/pkgs/by-name/li/libp11/package.nix
+++ b/pkgs/by-name/li/libp11/package.nix
@@ -10,17 +10,18 @@
 
 stdenv.mkDerivation rec {
   pname = "libp11";
-  version = "0.4.13";
+  version = "0.4.16";
 
   src = fetchFromGitHub {
     owner = "OpenSC";
     repo = "libp11";
     rev = "${pname}-${version}";
-    sha256 = "sha256-teYXlPtCt6ifQDArbCJWGrYl9pdr6V7HVpU4HXTPIco=";
+    sha256 = "sha256-uuFHchf5skoNtyXTmyGHB67hcuI1N2ILasFcf7scTWo=";
   };
 
   configureFlags = [
     "--with-enginesdir=${placeholder "out"}/lib/engines"
+    "--with-modulesdir=${placeholder "out"}/lib/ossl-modules"
   ];
 
   nativeBuildInputs = [
@@ -40,5 +41,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/OpenSC/libp11";
     license = licenses.lgpl21Plus;
     platforms = platforms.all;
+    maintainers = with lib.maintainers; [ joinemm ];
   };
 }
