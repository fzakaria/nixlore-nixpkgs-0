From: "staticdev" <staticdev-support@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] slskd: move upload settings under transfers
Date: Tue, 21 Jul 2026 20:55:08 +0000
Message-ID: <544340.patch.918cd8f1706c@nixpkgs.nixlore.dev>
In-Reply-To: <544340@nixpkgs.nixlore.dev>
References: <544340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544340/commits/918cd8f1706ce8018472338fb50164fe0aba4747
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md |  2 ++
 nixos/modules/services/web-apps/slskd.nix         | 15 +++++++++------
 2 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index d4b6c2ce9a16..8c1be6537c69 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -115,6 +115,8 @@
 
 - Package `overseerr` has been removed as the `overseerr` and `jellyseerr` projects were merged under `seerr`.
 
+- `slskd` has been updated to v0.25.0, which renames the `global` option to `transfers`. Please review the [changelog](https://github.com/slskd/slskd/releases#release-0.25.0).
+
 ## Other Notable Changes {#sec-release-26.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
index 581ecb1c725f..fda5147e2688 100644
--- a/nixos/modules/services/web-apps/slskd.nix
+++ b/nixos/modules/services/web-apps/slskd.nix
@@ -78,6 +78,9 @@ in
         '';
         default = { };
         type = submodule {
+          imports = [
+            (lib.mkRenamedOptionModule [ "global" ] [ "transfers" ])
+          ];
           freeformType = settingsFormat.type;
           options = {
             remote_file_management = mkEnableOption "modification of share contents through the web ui";
@@ -145,7 +148,7 @@ in
               };
             };
 
-            global = {
+            transfers = {
               upload = {
                 slots = mkOption {
                   type = ints.unsigned;
@@ -163,8 +166,8 @@ in
                 };
                 speed_limit = mkOption {
                   type = ints.unsigned;
-                  description = "Total download speed limit in kibibytes per second."; 
-                 };
+                  description = "Total download speed limit in kibibytes per second.";
+                };
               };
             };
 
@@ -264,9 +267,9 @@ in
       cfg = config.services.slskd;
 
       confWithoutNullValues = (
-        lib.filterAttrsRecursive (
-          key: value: (builtins.tryEval value).success && value != null
-        ) cfg.settings
+        lib.filterAttrsRecursive (key: value: (builtins.tryEval value).success && value != null) (
+          lib.removeAttrs cfg.settings [ "global" ]
+        )
       );
 
       configurationYaml = settingsFormat.generate "slskd.yml" confWithoutNullValues;
