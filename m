From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mealie: use concrete settings type
Date: Sun, 25 Oct 2026 12:01:30 +0000
Message-ID: <578771.patch.90592841d088@nixpkgs.nixlore.dev>
In-Reply-To: <578771@nixpkgs.nixlore.dev>
References: <578771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578771/commits/90592841d088b77c5fa6e8c562e1b22717216dda
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously booleans would be interpreted as "1" for true and "" for
false, this is unexpected.
We might as well use our type system to coerce values and be explicit about it.
---
 .../manual/release-notes/rl-2705.section.md   |  5 +-
 nixos/modules/services/web-apps/mealie.nix    | 46 +++++++++++++------
 nixos/tests/mealie.nix                        |  2 +-
 3 files changed, 37 insertions(+), 16 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 3b7a3b31f544..3543a360e81f 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -16,7 +16,10 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- [](#opt-services.mealie.settings) has a proper type now:
+  - Booleans are coerced to `"true"` and `"false"` instead of `"1"` and `""`.
+  - Values other than booleans, ints, strings, paths or packages will be rejected.
+  - `null` values now unset the value instead of producing an empty string.
 
 ## Other Notable Changes {#sec-release-27.05-notable-changes}
 
diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
index eef7b0607ffb..2cdb097ebad4 100644
--- a/nixos/modules/services/web-apps/mealie.nix
+++ b/nixos/modules/services/web-apps/mealie.nix
@@ -35,7 +35,23 @@ in
     };
 
     settings = lib.mkOption {
-      type = with lib.types; attrsOf anything;
+      type =
+        with lib.types;
+        attrsOf (
+          nullOr (
+            coercedTo
+              (oneOf [
+                bool
+                int
+              ])
+              lib.toJSON
+              (oneOf [
+                str
+                path
+                package
+              ])
+          )
+        );
       default = { };
       description = ''
         Configuration of the Mealie service.
@@ -91,14 +107,7 @@ in
       wants = [ "network-online.target" ];
       wantedBy = [ "multi-user.target" ];
 
-      environment = {
-        PRODUCTION = "true";
-        API_PORT = toString cfg.port;
-        BASE_URL = "http://localhost:${toString cfg.port}";
-        DATA_DIR = "/var/lib/mealie";
-        NLTK_DATA = pkgs.nltk-data.averaged-perceptron-tagger-eng;
-      }
-      // (builtins.mapAttrs (_: val: toString val) cfg.settings);
+      environment = cfg.settings;
 
       serviceConfig = {
         DynamicUser = true;
@@ -111,12 +120,21 @@ in
       };
     };
 
-    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
+    services.mealie.settings = lib.mkMerge [
+      (lib.mapAttrs (lib.const lib.mkOptionDefault) {
+        PRODUCTION = true;
+        API_PORT = cfg.port;
+        BASE_URL = "http://localhost:${toString cfg.port}";
+        DATA_DIR = "/var/lib/mealie";
+        NLTK_DATA = pkgs.nltk-data.averaged-perceptron-tagger-eng;
+      })
+      (lib.mkIf cfg.database.createLocally {
+        DB_ENGINE = "postgres";
+        POSTGRES_URL_OVERRIDE = "postgresql://mealie:@/mealie?host=/run/postgresql";
+      })
+    ];
 
-    services.mealie.settings = lib.mkIf cfg.database.createLocally {
-      DB_ENGINE = "postgres";
-      POSTGRES_URL_OVERRIDE = "postgresql://mealie:@/mealie?host=/run/postgresql";
-    };
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
 
     services.postgresql = lib.mkIf cfg.database.createLocally {
       enable = true;
diff --git a/nixos/tests/mealie.nix b/nixos/tests/mealie.nix
index f259f81d663f..be9fb194dab4 100644
--- a/nixos/tests/mealie.nix
+++ b/nixos/tests/mealie.nix
@@ -15,7 +15,7 @@
         services.mealie = {
           enable = true;
           port = 9001;
-          settings.ALLOW_SIGNUP = "true";
+          settings.ALLOW_SIGNUP = true;
         };
       };
       postgres = {
