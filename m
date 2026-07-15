From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lib/systemd-lib: remove optionalAttrs chain
Date: Wed, 15 Jul 2026 05:23:15 +0000
Message-ID: <542083.patch.02e0629f5777@nixpkgs.nixlore.dev>
In-Reply-To: <542083@nixpkgs.nixlore.dev>
References: <542083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542083/commits/02e0629f5777108112bc92d98e9550012efe30ae
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/systemd-lib.nix | 83 +++++++++++++++++----------------------
 1 file changed, 37 insertions(+), 46 deletions(-)

diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
index 99cc42c48a1d..cc70216fccbd 100644
--- a/nixos/lib/systemd-lib.nix
+++ b/nixos/lib/systemd-lib.nix
@@ -592,52 +592,43 @@ rec {
     }:
     {
       config = {
-        unitConfig =
-          optionalAttrs (config.requires != [ ]) { Requires = toString config.requires; }
-          // optionalAttrs (config.wants != [ ]) { Wants = toString config.wants; }
-          // optionalAttrs (config.upholds != [ ]) { Upholds = toString config.upholds; }
-          // optionalAttrs (config.after != [ ]) { After = toString config.after; }
-          // optionalAttrs (config.before != [ ]) { Before = toString config.before; }
-          // optionalAttrs (config.bindsTo != [ ]) { BindsTo = toString config.bindsTo; }
-          // optionalAttrs (config.partOf != [ ]) { PartOf = toString config.partOf; }
-          // optionalAttrs (config.conflicts != [ ]) { Conflicts = toString config.conflicts; }
-          // optionalAttrs (config.requisite != [ ]) { Requisite = toString config.requisite; }
-          // optionalAttrs (config ? restartTriggers && config.restartTriggers != [ ]) {
-            X-Restart-Triggers = "${pkgs.writeText "X-Restart-Triggers-${name}" (
-              pipe config.restartTriggers [
-                flatten
-                (map (x: if isPath x then "${x}" else x))
-                toString
-              ]
-            )}";
-          }
-          // optionalAttrs (config ? reloadTriggers && config.reloadTriggers != [ ]) {
-            X-Reload-Triggers = "${pkgs.writeText "X-Reload-Triggers-${name}" (
-              pipe config.reloadTriggers [
-                flatten
-                (map (x: if isPath x then "${x}" else x))
-                toString
-              ]
-            )}";
-          }
-          // optionalAttrs (config.description != "") {
-            Description = config.description;
-          }
-          // optionalAttrs (config.documentation != [ ]) {
-            Documentation = toString config.documentation;
-          }
-          // optionalAttrs (config.onFailure != [ ]) {
-            OnFailure = toString config.onFailure;
-          }
-          // optionalAttrs (config.onSuccess != [ ]) {
-            OnSuccess = toString config.onSuccess;
-          }
-          // optionalAttrs (options.startLimitIntervalSec.isDefined) {
-            StartLimitIntervalSec = toString config.startLimitIntervalSec;
-          }
-          // optionalAttrs (options.startLimitBurst.isDefined) {
-            StartLimitBurst = toString config.startLimitBurst;
-          };
+        unitConfig = {
+          ${if config.requires != [ ] then "Requires" else null} = toString config.requires;
+          ${if config.wants != [ ] then "Wants" else null} = toString config.wants;
+          ${if config.upholds != [ ] then "Upholds" else null} = toString config.upholds;
+          ${if config.after != [ ] then "After" else null} = toString config.after;
+          ${if config.before != [ ] then "Before" else null} = toString config.before;
+          ${if config.bindsTo != [ ] then "BindsTo" else null} = toString config.bindsTo;
+          ${if config.partOf != [ ] then "PartOf" else null} = toString config.partOf;
+          ${if config.conflicts != [ ] then "Conflicts" else null} = toString config.conflicts;
+          ${if config.requisite != [ ] then "Requisite" else null} = toString config.requisite;
+          ${if config.description != "" then "Description" else null} = config.description;
+          ${if config.documentation != [ ] then "Documentation" else null} = toString config.documentation;
+          ${if config.onFailure != [ ] then "OnFailure" else null} = toString config.onFailure;
+          ${if config.onSuccess != [ ] then "OnSuccess" else null} = toString config.onSuccess;
+          ${if options.startLimitIntervalSec.isDefined then "StartLimitIntervalSec" else null} =
+            toString config.startLimitIntervalSec;
+          ${if options.startLimitBurst.isDefined then "StartLimitBurst" else null} =
+            toString config.startLimitBurst;
+        }
+        // optionalAttrs (config ? restartTriggers && config.restartTriggers != [ ]) {
+          X-Restart-Triggers = "${pkgs.writeText "X-Restart-Triggers-${name}" (
+            pipe config.restartTriggers [
+              flatten
+              (map (x: if isPath x then "${x}" else x))
+              toString
+            ]
+          )}";
+        }
+        // optionalAttrs (config ? reloadTriggers && config.reloadTriggers != [ ]) {
+          X-Reload-Triggers = "${pkgs.writeText "X-Reload-Triggers-${name}" (
+            pipe config.reloadTriggers [
+              flatten
+              (map (x: if isPath x then "${x}" else x))
+              toString
+            ]
+          )}";
+        };
       };
     };
 
