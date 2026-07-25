From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/bird: Refactor run0 wrapper installation
Date: Sat, 25 Jul 2026 14:04:21 +0000
Message-ID: <545617.patch.a25f1988dc41@nixpkgs.nixlore.dev>
In-Reply-To: <545617@nixpkgs.nixlore.dev>
References: <545617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545617/commits/a25f1988dc41bcba1c9b7bd6599a1dc7b156fcf4
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit refactors the run0 wrapper installation by making use of
the previously added mkMerge call as well as by adding a warning in
the case that run0 is disabled.
---
 nixos/modules/services/networking/bird.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/bird.nix b/nixos/modules/services/networking/bird.nix
index b31cb15ddfa2..4b0538677337 100644
--- a/nixos/modules/services/networking/bird.nix
+++ b/nixos/modules/services/networking/bird.nix
@@ -7,12 +7,15 @@
 
 let
   inherit (lib)
+    mkBefore
     mkEnableOption
     mkIf
     mkMerge
     mkOption
+    optional
     optionalString
     types
+    warnIfNot
     ;
 
   cfg = config.services.bird;
@@ -100,7 +103,7 @@ in
   ###### implementation
   config = mkIf cfg.enable (mkMerge [
     {
-      environment.systemPackages = (lib.optional cfg.installWrapper userWrapper) ++ [ cfg.package ];
+      environment.systemPackages = [ cfg.package ];
 
       environment.etc."bird/bird.conf".source = pkgs.writeTextFile {
         name = "bird";
@@ -148,6 +151,15 @@ in
         groups.bird = { };
       };
     }
+
+    (mkIf cfg.installWrapper {
+      environment.systemPackages = mkBefore [ userWrapper ];
+
+      # Do not enable run0 without explicit consent, but warn instead.
+      warnings = optional (
+        !config.security.run0.enable
+      ) "security.run0.enable must be set to true for services.bird.installWrapper to take effect!";
+    })
   ]);
 
   meta = {
