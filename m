From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nix-serve: update to componentized Nix
Date: Sat, 06 Sep 2025 14:43:54 +0000
Message-ID: <440681.patch.5ce0a82d0c12@nixpkgs.nixlore.dev>
In-Reply-To: <440681@nixpkgs.nixlore.dev>
References: <440681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440681/commits/5ce0a82d0c12408ee6f86feb388996f20d0efdfe
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Guillame Maudoux <layus.on@gmail.com>
---
 pkgs/by-name/ni/nix-serve/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nix-serve/package.nix b/pkgs/by-name/ni/nix-serve/package.nix
index 943b3f76f863..0f7d81484843 100644
--- a/pkgs/by-name/ni/nix-serve/package.nix
+++ b/pkgs/by-name/ni/nix-serve/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   bzip2,
   nix,
+  perl,
   makeWrapper,
   nixosTests,
 }:
@@ -11,6 +12,7 @@
 let
   rev = "a7e046db4b29d422fc9aac60ea6b82b31399951a";
   sha256 = "sha256-6ZQ0OLijq6UtOtUqRdFC19+helhU0Av6MvGCZf6XmcQ=";
+  inherit (nix.libs) nix-perl-bindings;
 in
 
 stdenv.mkDerivation {
@@ -31,11 +33,11 @@ stdenv.mkDerivation {
     install -Dm0755 nix-serve.psgi $out/libexec/nix-serve/nix-serve.psgi
 
     makeWrapper ${
-      nix.perl-bindings.perl.withPackages (p: [
+      perl.withPackages (p: [
         p.DBDSQLite
         p.Plack
         p.Starman
-        nix.perl-bindings
+        nix-perl-bindings
       ])
     }/bin/starman $out/bin/nix-serve \
       --prefix PATH : "${
