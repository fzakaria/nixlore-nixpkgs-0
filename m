From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turnon: 2.7.4 -> 2.9.3
Date: Tue, 16 Sep 2025 12:04:57 +0000
Message-ID: <443407.patch.c4184c3a521b@nixpkgs.nixlore.dev>
In-Reply-To: <443407@nixpkgs.nixlore.dev>
References: <443407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443407/commits/c4184c3a521b9ce1975b1874a35e686a108745a8
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove Devel suffix from APPID and disabled dbusactivatable
---
 pkgs/by-name/tu/turnon/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/turnon/package.nix b/pkgs/by-name/tu/turnon/package.nix
index 69f4ee1e4974..1fa81fb30e80 100644
--- a/pkgs/by-name/tu/turnon/package.nix
+++ b/pkgs/by-name/tu/turnon/package.nix
@@ -14,7 +14,7 @@
 }:
 
 let
-  version = "2.7.4";
+  version = "2.9.3";
 in
 rustPlatform.buildRustPackage {
   pname = "turnon";
@@ -25,10 +25,10 @@ rustPlatform.buildRustPackage {
     owner = "swsnr";
     repo = "turnon";
     rev = "v${version}";
-    hash = "sha256-RTLFajUMJHZoXKhy83G3c7a2fZ+P6CZXadFpbcPFLY8=";
+    hash = "sha256-2dPvIuD7gVfhr/E5szJ5rqWL5yRJKZoj2lV+W9CyCjI=";
   };
 
-  cargoHash = "sha256-8vqsQPbl3c2++8T5bjDjAWzm00qSDogT1YaumOC7qzk=";
+  cargoHash = "sha256-e0Hds/y3qh7Th+ZTqHIfVleh3vmDlKKJ5Bwt64g5c60=";
 
   doCheck = true;
 
@@ -59,7 +59,9 @@ rustPlatform.buildRustPackage {
     substituteInPlace justfile \
         --replace-fail "version := \`git describe\`" "version := \"${version}\"" \
         --replace-fail "DESTPREFIX := '/app'" "DESTPREFIX := '$out'" \
+        --replace-fail "APPID := 'de.swsnr.turnon.Devel'" "APPID := 'de.swsnr.turnon'" \
         --replace-fail "just --list" "just compile" # Replacing the default recipe with the compile command as just-hook-buildPhase runs the default recipe to compile the package.
+    substituteInPlace de.swsnr.turnon.desktop --replace-fail "DBusActivatable=true" "DBusActivatable=false"
   '';
 
   postBuild = ''
