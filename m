From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] nixos/firewall: use types.record for allowed{TCP,UDP}PortRanges
Date: Sun, 12 Apr 2026 07:41:57 +0000
Message-ID: <509197.patch.e0bc2213d52a@nixpkgs.nixlore.dev>
In-Reply-To: <509197@nixpkgs.nixlore.dev>
References: <509197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509197/commits/e0bc2213d52a4d4bb35970c079d8dc1aa04c9151
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous `attrsOf port` accepted arbitrary keys, which both wastes
the attrsOf merge machinery and silently allowed typos such as
`{ form = 80; to = 90; }`. A two-field record is the natural fit,
gives better error messages, and renders the from/to fields in the
manual.
---
 nixos/modules/services/networking/firewall.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
index 95308c2a9cfc..2d3bdbe00e67 100644
--- a/nixos/modules/services/networking/firewall.nix
+++ b/nixos/modules/services/networking/firewall.nix
@@ -8,6 +8,20 @@ let
 
   cfg = config.networking.firewall;
 
+  portRange = lib.types.record {
+    declarations = [ ./firewall.nix ];
+    fields = {
+      from = {
+        type = lib.types.port;
+        description = "The start of the port range, inclusive.";
+      };
+      to = {
+        type = lib.types.port;
+        description = "The end of the port range, inclusive.";
+      };
+    };
+  };
+
   canonicalizePortList = ports: lib.unique (builtins.sort builtins.lessThan ports);
 
   commonOptions = {
@@ -26,7 +40,7 @@ let
     };
 
     allowedTCPPortRanges = lib.mkOption {
-      type = lib.types.listOf (lib.types.attrsOf lib.types.port);
+      type = lib.types.listOf portRange;
       default = [ ];
       example = [
         {
@@ -51,7 +65,7 @@ let
     };
 
     allowedUDPPortRanges = lib.mkOption {
-      type = lib.types.listOf (lib.types.attrsOf lib.types.port);
+      type = lib.types.listOf portRange;
       default = [ ];
       example = [
         {
