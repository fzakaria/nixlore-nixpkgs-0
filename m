From: "Jamie McClymont" <jamie@kwiius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/nginx-variants: bring back handling of duplicate package names
Date: Wed, 13 Aug 2025 12:41:42 +0000
Message-ID: <433380.patch.4864ab4099e1@nixpkgs.nixlore.dev>
In-Reply-To: <433380@nixpkgs.nixlore.dev>
References: <433380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433380/commits/4864ab4099e1a966d4098219f80b0f41380ab7ae
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partially reverts 86efccfa45b058d51c429105dc2108e2ad1da005

Package names are non-unique, so tests were being silently dropped
from the attrset
---
 nixos/tests/nginx-variants.nix | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/nixos/tests/nginx-variants.nix b/nixos/tests/nginx-variants.nix
index c5bc6b1ab062..0e845b3414d4 100644
--- a/nixos/tests/nginx-variants.nix
+++ b/nixos/tests/nginx-variants.nix
@@ -1,10 +1,10 @@
 { pkgs, runTest, ... }:
 builtins.listToAttrs (
   builtins.map
-    (nginxPackage: {
-      name = pkgs.lib.getName nginxPackage;
+    (packageName: {
+      name = packageName;
       value = runTest {
-        name = "nginx-variant-${pkgs.lib.getName nginxPackage}";
+        name = "nginx-variant-${packageName}";
 
         nodes.machine =
           { pkgs, ... }:
@@ -12,7 +12,7 @@ builtins.listToAttrs (
             services.nginx = {
               enable = true;
               virtualHosts.localhost.locations."/".return = "200 'foo'";
-              package = nginxPackage;
+              package = pkgs.${packageName};
             };
           };
 
@@ -24,13 +24,13 @@ builtins.listToAttrs (
       };
     })
     [
-      pkgs.angie
-      pkgs.angieQuic
-      pkgs.nginxStable
-      pkgs.nginxMainline
-      pkgs.nginxQuic
-      pkgs.nginxShibboleth
-      pkgs.openresty
-      pkgs.tengine
+      "angie"
+      "angieQuic"
+      "nginxStable"
+      "nginxMainline"
+      "nginxQuic"
+      "nginxShibboleth"
+      "openresty"
+      "tengine"
     ]
 )
