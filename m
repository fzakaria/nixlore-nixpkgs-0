From: "unlsycn" <unlsycn@unlsycn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/headscale: migrate ephemeral timeout setting
Date: Tue, 21 Jul 2026 14:23:58 +0000
Message-ID: <544239.patch.41e84e455482@nixpkgs.nixlore.dev>
In-Reply-To: <544239@nixpkgs.nixlore.dev>
References: <544239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544239/commits/41e84e455482f110bfdf15454f97865265dff4b9
X-GitHub-Login: unlsycn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/headscale.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
index 7bd21230ccad..fa52c6cdfecb 100644
--- a/nixos/modules/services/networking/headscale.nix
+++ b/nixos/modules/services/networking/headscale.nix
@@ -97,6 +97,7 @@ in
           lib.showWarnings settings.warnings (
             (lib.removeAttrs settings [
               "assertions"
+              "ephemeral_node_inactivity_timeout"
               "warnings"
             ])
             // {
@@ -114,6 +115,10 @@ in
           imports = [
             ../../misc/assertions.nix
             (lib.mkRenamedOptionModule [ "dns" "split" ] [ "dns" "nameservers" "split" ])
+            (lib.mkRenamedOptionModule
+              [ "ephemeral_node_inactivity_timeout" ]
+              [ "node" "ephemeral" "inactivity_timeout" ]
+            )
           ];
 
           options = {
@@ -217,7 +222,7 @@ in
               };
             };
 
-            ephemeral_node_inactivity_timeout = lib.mkOption {
+            node.ephemeral.inactivity_timeout = lib.mkOption {
               type = lib.types.str;
               default = "30m";
               description = ''
@@ -627,7 +632,7 @@ in
     )
     (mkRenamedOptionModule
       [ "services" "headscale" "ephemeralNodeInactivityTimeout" ]
-      [ "services" "headscale" "settings" "ephemeral_node_inactivity_timeout" ]
+      [ "services" "headscale" "settings" "node" "ephemeral" "inactivity_timeout" ]
     )
     (mkRenamedOptionModule
       [ "services" "headscale" "logLevel" ]
