From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] greetd: only define legacy passthrus on `allowAliases`
Date: Wed, 19 Nov 2025 16:57:19 +0000
Message-ID: <463237.patch.1b46ee63efdb@nixpkgs.nixlore.dev>
In-Reply-To: <463237@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237/commits/1b46ee63efdb4de326dd0c5a0034e48eae8f3aea
X-GitHub-Login: YongDo-Hyun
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
 
