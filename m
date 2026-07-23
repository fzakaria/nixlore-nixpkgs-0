From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/resolved: apply transformations to keys within resolved section
Date: Thu, 23 Jul 2026 01:09:15 +0000
Message-ID: <544736.patch.49c3f733f94c@nixpkgs.nixlore.dev>
In-Reply-To: <544736@nixpkgs.nixlore.dev>
References: <544736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544736/commits/49c3f733f94cd70227e70666520e4badd20fa278
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because all options are below the [Resolve] section, and we nest them as
such below `settings.Resolve` we need to apply the transformations one
level down for it to match the relevant keys.

(cherry picked from commit 66353ca989dd68b3070f8932c048860e8354bc01)
---
 nixos/modules/system/boot/resolved.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index da2b57285a76..78863eb82b4d 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -30,9 +30,8 @@ let
 
   dnsmasqResolve = config.services.dnsmasq.enable && config.services.dnsmasq.resolveLocalQueries;
 
-  transformSettings =
-    settings:
-    lib.mapAttrs (
+  transformSettings = settings: {
+    Resolve = lib.mapAttrs (
       key: value:
       # concat lists for options that should result in space-separated values
       if
@@ -46,7 +45,8 @@ let
         concatStringsSep " " value
       else
         value
-    ) settings;
+    ) settings.Resolve;
+  };
 
   resolvedConf = settingsToSections (transformSettings cfg.settings);
 in
