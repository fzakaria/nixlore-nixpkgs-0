From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] greetd: clean up and modernize
Date: Tue, 22 Jul 2025 19:14:05 +0000
Message-ID: <427540.patch.78e7bb6ad583@nixpkgs.nixlore.dev>
In-Reply-To: <427540@nixpkgs.nixlore.dev>
References: <427540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427540/commits/78e7bb6ad583bb5e9f0d3a58a175a1c7f018b543
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- removed `with lib;`
- replaced `rec` with `finalAttrs`
- removed redundant `useFetchCargoVendor`
- updated fetcher attrs
---
 pkgs/by-name/gr/greetd/package.nix | 45 +++++++++++++++++-------------
 1 file changed, 25 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/gr/greetd/package.nix b/pkgs/by-name/gr/greetd/package.nix
index 52a9d87f9c5e..2cc5aa18ad13 100644
--- a/pkgs/by-name/gr/greetd/package.nix
+++ b/pkgs/by-name/gr/greetd/package.nix
@@ -6,7 +6,6 @@
   scdoc,
   installShellFiles,
   # legacy passthrus
-  greetd,
   gtkgreet,
   qtgreet,
   regreet,
@@ -14,15 +13,15 @@
   wlgreet,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "greetd";
   version = "0.10.3";
 
   src = fetchFromSourcehut {
     owner = "~kennylevinsen";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-jgvYnjt7j4uubpBxrYM3YiUfF1PWuHAN1kwnv6Y+bMg=";
+    repo = "greetd";
+    rev = finalAttrs.version;
+    hash = "sha256-jgvYnjt7j4uubpBxrYM3YiUfF1PWuHAN1kwnv6Y+bMg=";
   };
 
   cargoHash = "sha256-JwTLZawY9+M09IDbMPoNUcNrnW1C2OVlEVn1n7ol6dY=";
@@ -45,18 +44,24 @@ rustPlatform.buildRustPackage rec {
   '';
 
   # Added 2025-07-23. To be deleted on 26.05
-  passthru = lib.mapAttrs (k: lib.warnOnInstantiate "`greetd.${k}` was renamed to `${k}`") {
-    inherit
-      greetd
-      gtkgreet
-      qtgreet
-      regreet
-      tuigreet
-      wlgreet
-      ;
-  };
+  passthru =
+    let
+      warnPassthru = name: lib.warnOnInstantiate "`greetd.${name}` was renamed to `${name}`";
+    in
+    lib.mapAttrs warnPassthru {
+      inherit
+        gtkgreet
+        qtgreet
+        regreet
+        tuigreet
+        wlgreet
+        ;
+    }
+    // {
+      greetd = warnPassthru "greetd" finalAttrs.finalPackage;
+    };
 
-  meta = with lib; {
+  meta = {
     description = "Minimal and flexible login manager daemon";
     longDescription = ''
       greetd is a minimal and flexible login manager daemon
@@ -65,8 +70,8 @@ rustPlatform.buildRustPackage rec {
     '';
     homepage = "https://sr.ht/~kennylevinsen/greetd/";
     mainProgram = "greetd";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ];
+    platforms = lib.platforms.linux;
   };
-}
+})
