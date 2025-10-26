From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/34] nixos/keepalived: flatten map -> concatMap
Date: Sun, 26 Oct 2025 11:13:02 +0000
Message-ID: <455788.patch.516b0d10b33b@nixpkgs.nixlore.dev>
In-Reply-To: <455788@nixpkgs.nixlore.dev>
References: <455788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455788/commits/516b0d10b33b82287c16c9807e96e112a6973a41
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/keepalived/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/keepalived/default.nix b/nixos/modules/services/networking/keepalived/default.nix
index 61f9d0b5afd9..e21b7b2420b5 100644
--- a/nixos/modules/services/networking/keepalived/default.nix
+++ b/nixos/modules/services/networking/keepalived/default.nix
@@ -143,8 +143,8 @@ let
         message = "services.keepalived.vrrpInstances.${i.name}.vmacXmitBase has no effect when services.keepalived.vrrpInstances.${i.name}.useVmac is not set.";
       }
     ]
-    ++ flatten (map (virtualIpAssertions i.name) i.virtualIps)
-    ++ flatten (map (vrrpScriptAssertion i.name) i.trackScripts);
+    ++ concatMap (virtualIpAssertions i.name) i.virtualIps
+    ++ concatMap (vrrpScriptAssertion i.name) i.trackScripts;
 
   virtualIpAssertions = vrrpName: ip: [
     {
@@ -323,7 +323,7 @@ in
 
   config = mkIf cfg.enable {
 
-    assertions = flatten (map vrrpInstanceAssertions vrrpInstances);
+    assertions = concatMap vrrpInstanceAssertions vrrpInstances;
 
     networking.firewall = lib.mkIf cfg.openFirewall {
       extraCommands = ''
