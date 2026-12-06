From: "FlashOnFire_" <flashonfire@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ddclient: use JSON::PP from perl
Date: Sun, 06 Dec 2026 20:11:26 +0000
Message-ID: <598439.patch.45345b402538@nixpkgs.nixlore.dev>
In-Reply-To: <598439@nixpkgs.nixlore.dev>
References: <598439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598439/commits/45345b4025381bec45284f9636c2001a005672a7
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddclient/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/dd/ddclient/package.nix b/pkgs/by-name/dd/ddclient/package.nix
index c180d68b65aa..604728dbba1b 100644
--- a/pkgs/by-name/dd/ddclient/package.nix
+++ b/pkgs/by-name/dd/ddclient/package.nix
@@ -7,9 +7,6 @@
   curl,
 }:
 
-let
-  myPerl = perl.withPackages (ps: [ ps.JSONPP ]);
-in
 perlPackages.buildPerlPackage rec {
   pname = "ddclient";
   version = "4.0.0";
@@ -33,7 +30,7 @@ perlPackages.buildPerlPackage rec {
   ];
 
   buildInputs = [
-    myPerl
+    perl
   ];
 
   strictDeps = true;
@@ -41,7 +38,7 @@ perlPackages.buildPerlPackage rec {
   # Prevent ddclient from picking up build time perl which is implicitly added
   # by buildPerlPackage.
   configureFlags = [
-    "--with-perl=${lib.getExe myPerl}"
+    "--with-perl=${lib.getExe perl}"
   ];
 
   installPhase = ''
