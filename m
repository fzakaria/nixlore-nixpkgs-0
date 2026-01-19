From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/resolved: resurrect extraConfig as a deprecated option
Date: Mon, 19 Jan 2026 00:44:25 +0000
Message-ID: <481484.patch.6e5f7e8c11a4@nixpkgs.nixlore.dev>
In-Reply-To: <481484@nixpkgs.nixlore.dev>
References: <481484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481484/commits/6e5f7e8c11a4ae51b022408c8f49f3c7fa5e0a32
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is quite important when sharing config between stable and
unstable systems
---
 nixos/modules/system/boot/resolved.nix | 26 ++++++++++++++++++++------
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index cc7f1096e8b3..6b7d998d249d 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -20,6 +20,7 @@ let
     mkOrder
     mkRenamedOptionModule
     mkRemovedOptionModule
+    optional
     optionalAttrs
     types
     ;
@@ -46,7 +47,13 @@ let
         value
     ) settings;
 
-  resolvedConf = settingsToSections (transformSettings cfg.settings);
+  ## since [Resolve] is the only possible section in settings
+  ## and extraConfig is deprecated, this should be good enough
+  resolvedConf = ''
+    ${settingsToSections (transformSettings cfg.settings)}
+    ${cfg.extraConfig}
+  '';
+
 in
 {
   imports = [
@@ -70,11 +77,10 @@ in
       [ "services" "resolved" "dnsovertls" ]
       [ "services" "resolved" "settings" "Resolve" "DNSOverTLS" ]
     )
-    (mkRemovedOptionModule [
-      "services"
-      "resolved"
-      "extraConfig"
-    ] "Use services.resolved.settings instead")
+    {
+      warnings = optional (cfg.extraConfig != "")
+        "services.resolved.extraConfig is deprecated; use services.resolved.settings.Resolve";
+    }
   ];
 
   options = {
@@ -132,6 +138,14 @@ in
         };
       };
 
+      extraConfig = mkOption {
+        default = "";
+        type = types.lines;
+        description = ''
+          DEPRECATED: use 'services.resolved.settings.Resolve' instead
+          Extra config to append to resolved.conf.
+        '';
+      };
     };
 
     boot.initrd.services.resolved.enable = mkOption {
