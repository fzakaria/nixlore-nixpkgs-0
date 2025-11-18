From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] greetd: only define legacy passthrus on `allowAliases`
Date: Tue, 18 Nov 2025 05:50:57 +0000
Message-ID: <462786.patch.5de850caa490@nixpkgs.nixlore.dev>
In-Reply-To: <462786@nixpkgs.nixlore.dev>
References: <462786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462786/commits/5de850caa490b1edd4ddf13aec6a3cbb89ce9faa
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/greetd/package.nix | 23 +++++++++++++----------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/gr/greetd/package.nix b/pkgs/by-name/gr/greetd/package.nix
index a7aa7a4e03b1..c6c65e452dec 100644
--- a/pkgs/by-name/gr/greetd/package.nix
+++ b/pkgs/by-name/gr/greetd/package.nix
@@ -1,6 +1,7 @@
 {
   rustPlatform,
   lib,
+  config,
   fetchFromSourcehut,
   pam,
   scdoc,
@@ -49,17 +50,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
     let
       warnPassthru = name: lib.warnOnInstantiate "`greetd.${name}` was renamed to `${name}`";
     in
-    lib.mapAttrs warnPassthru {
-      inherit
-        gtkgreet
-        qtgreet
-        regreet
-        tuigreet
-        wlgreet
-        ;
-    }
+    lib.mapAttrs warnPassthru (
+      lib.optionalAttrs config.allowAliases {
+        inherit
+          gtkgreet
+          qtgreet
+          regreet
+          tuigreet
+          wlgreet
+          ;
+        greetd = finalAttrs.finalPackage;
+      }
+    )
     // {
-      greetd = warnPassthru "greetd" finalAttrs.finalPackage;
       updateScript = nix-update-script { };
     };
 
