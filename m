From: "Seudonym" <wk170179@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/syncthing: fix defaults config
Date: Mon, 08 Jun 2026 09:28:36 +0000
Message-ID: <529449.patch.34e9e9e4067e@nixpkgs.nixlore.dev>
In-Reply-To: <529449@nixpkgs.nixlore.dev>
References: <529449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529449/commits/34e9e9e4067ef616555ad6247eb3539fa168bc3b
X-GitHub-Login: Seudonym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/syncthing.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index dc338f783858..6925950a048f 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -301,7 +301,7 @@ let
     +
       /*
         Now we update the other settings defined in cleanedConfig which are not
-        "folders", "devices", or "guiPasswordFile".
+        "folders", "devices", "guiPasswordFile", or "defaults".
       */
       (lib.pipe cleanedConfig [
         builtins.attrNames
@@ -309,6 +309,7 @@ let
           "folders"
           "devices"
           "guiPasswordFile"
+          "defaults"
         ])
         (map (subOption: ''
           curl -X PUT -d ${
@@ -317,6 +318,19 @@ let
         ''))
         (lib.concatStringsSep "\n")
       ])
+    +
+      # Handle the "defaults" option separately, as it has multiple sub-endpoints.
+      (lib.optionalString (cleanedConfig ? defaults) (
+        lib.pipe cleanedConfig.defaults [
+          builtins.attrNames
+          (map (subOption: ''
+            curl -X PUT -d ${
+              lib.escapeShellArg (builtins.toJSON cleanedConfig.defaults.${subOption})
+            } ${curlAddressArgs "/rest/config/defaults/${subOption}"}
+          ''))
+          (lib.concatStringsSep "\n")
+        ]
+      ))
     +
       # Now we hash the contents of guiPasswordFile and use the result to update the gui password
       (lib.optionalString (cfg.guiPasswordFile != null) ''
