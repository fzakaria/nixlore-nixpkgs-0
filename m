From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] greetd: purge greeter aliases
Date: Thu, 26 Mar 2026 20:36:14 +0000
Message-ID: <503844.patch.97bfb5a0621f@nixpkgs.nixlore.dev>
In-Reply-To: <503844@nixpkgs.nixlore.dev>
References: <503844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503844/commits/97bfb5a0621f7978e73cd68033fc3813cfaf45da
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to #427540
---
 pkgs/by-name/gr/greetd/package.nix | 28 +---------------------------
 1 file changed, 1 insertion(+), 27 deletions(-)

diff --git a/pkgs/by-name/gr/greetd/package.nix b/pkgs/by-name/gr/greetd/package.nix
index c6c65e452dec..0e13f6b07c9f 100644
--- a/pkgs/by-name/gr/greetd/package.nix
+++ b/pkgs/by-name/gr/greetd/package.nix
@@ -1,18 +1,11 @@
 {
   rustPlatform,
   lib,
-  config,
   fetchFromSourcehut,
   pam,
   scdoc,
   installShellFiles,
   nix-update-script,
-  # legacy passthrus
-  gtkgreet,
-  qtgreet,
-  regreet,
-  tuigreet,
-  wlgreet,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -45,26 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installManPage man/*
   '';
 
-  # Added 2025-07-23. To be deleted on 26.05
-  passthru =
-    let
-      warnPassthru = name: lib.warnOnInstantiate "`greetd.${name}` was renamed to `${name}`";
-    in
-    lib.mapAttrs warnPassthru (
-      lib.optionalAttrs config.allowAliases {
-        inherit
-          gtkgreet
-          qtgreet
-          regreet
-          tuigreet
-          wlgreet
-          ;
-        greetd = finalAttrs.finalPackage;
-      }
-    )
-    // {
-      updateScript = nix-update-script { };
-    };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Minimal and flexible login manager daemon";
