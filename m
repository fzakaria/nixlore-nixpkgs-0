From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turnon: 2.9.3 -> 3.2.2
Date: Sun, 09 Aug 2026 16:21:22 +0000
Message-ID: <550843.patch.c4821b13182c@nixpkgs.nixlore.dev>
In-Reply-To: <550843@nixpkgs.nixlore.dev>
References: <550843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550843/commits/c4821b13182c12ebbe959a339125303f695c5130
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turnon/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tu/turnon/package.nix b/pkgs/by-name/tu/turnon/package.nix
index 117d223342b9..e22cb0e6738c 100644
--- a/pkgs/by-name/tu/turnon/package.nix
+++ b/pkgs/by-name/tu/turnon/package.nix
@@ -14,7 +14,7 @@
 }:
 
 let
-  version = "2.9.3";
+  version = "3.2.2";
 in
 rustPlatform.buildRustPackage {
   pname = "turnon";
@@ -24,10 +24,10 @@ rustPlatform.buildRustPackage {
     owner = "swsnr";
     repo = "turnon";
     rev = "v${version}";
-    hash = "sha256-2dPvIuD7gVfhr/E5szJ5rqWL5yRJKZoj2lV+W9CyCjI=";
+    hash = "sha256-GccO6zwIR/JFdKE3uUQZ3RaBMm9tHumP7jpZRb6n5uU=";
   };
 
-  cargoHash = "sha256-e0Hds/y3qh7Th+ZTqHIfVleh3vmDlKKJ5Bwt64g5c60=";
+  cargoHash = "sha256-5FBVDNzmen/GnfN6JBmxU4et9gkxZt8RjSD12t/2THI=";
 
   doCheck = true;
 
@@ -56,7 +56,7 @@ rustPlatform.buildRustPackage {
 
   postPatch = ''
     substituteInPlace justfile \
-        --replace-fail "version := \`git describe\`" "version := \"${version}\"" \
+        --replace-fail "version := \`git describe --always\`" "version := \"${version}\"" \
         --replace-fail "DESTPREFIX := '/app'" "DESTPREFIX := '$out'" \
         --replace-fail "APPID := 'de.swsnr.turnon.Devel'" "APPID := 'de.swsnr.turnon'" \
         --replace-fail "just --list" "just compile" # Replacing the default recipe with the compile command as just-hook-buildPhase runs the default recipe to compile the package.
