From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] nixos/tests/radicle: fmt
Date: Sat, 07 Nov 2026 15:32:40 +0000
Message-ID: <584537.patch.b6caece47239@nixpkgs.nixlore.dev>
In-Reply-To: <584537@nixpkgs.nixlore.dev>
References: <584537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584537/commits/b6caece47239f38567374f70259361f209b244fa
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/radicle.nix | 72 +++++++++++++++++++----------------------
 1 file changed, 33 insertions(+), 39 deletions(-)

diff --git a/nixos/tests/radicle.nix b/nixos/tests/radicle.nix
index dc8e1d042176..b9bfd3b25ba8 100644
--- a/nixos/tests/radicle.nix
+++ b/nixos/tests/radicle.nix
@@ -36,9 +36,7 @@ let
           ${nodes.seed.networking.primaryIPAddress} ${nodes.seed.services.radicle.httpd.nginx.serverName}
         '';
       };
-      security.pki.certificateFiles = [
-        seed-tls-certs.ca.cert
-      ];
+      security.pki.certificateFiles = [ seed-tls-certs.ca.cert ];
     };
 
   radicleConfig =
@@ -46,9 +44,7 @@ let
     alias:
     pkgs.writeText "config.json" (
       builtins.toJSON {
-        preferredSeeds = [
-          "${seed-nid}@seed:${toString nodes.seed.services.radicle.node.listenPort}"
-        ];
+        preferredSeeds = [ "${seed-nid}@seed:${toString nodes.seed.services.radicle.node.listenPort}" ];
         node = {
           inherit alias;
           relay = "never";
@@ -66,49 +62,47 @@ in
   meta.maintainers = lib.teams.radicle.members;
 
   nodes = {
-    seed =
-      { pkgs, config, ... }:
-      {
-        imports = [ commonHostConfig ];
+    seed = { pkgs, config, ... }: {
+      imports = [ commonHostConfig ];
 
-        virtualisation.credentials = {
-          "dev.radicle.node.secret".source = "${seed-ssh-keys.snakeOilEd25519PrivateKey}";
-        };
+      virtualisation.credentials = {
+        "dev.radicle.node.secret".source = "${seed-ssh-keys.snakeOilEd25519PrivateKey}";
+      };
 
-        services.radicle = {
+      services.radicle = {
+        enable = true;
+        publicKey = seed-ssh-keys.snakeOilEd25519PublicKey;
+        node = {
+          openFirewall = true;
+        };
+        httpd = {
           enable = true;
-          publicKey = seed-ssh-keys.snakeOilEd25519PublicKey;
-          node = {
-            openFirewall = true;
-          };
-          httpd = {
-            enable = true;
-            nginx = {
-              serverName = seed-tls-certs.domain;
-              addSSL = true;
-              sslCertificate = seed-tls-certs.${seed-tls-certs.domain}.cert;
-              sslCertificateKey = seed-tls-certs.${seed-tls-certs.domain}.key;
-            };
+          nginx = {
+            serverName = seed-tls-certs.domain;
+            addSSL = true;
+            sslCertificate = seed-tls-certs.${seed-tls-certs.domain}.cert;
+            sslCertificateKey = seed-tls-certs.${seed-tls-certs.domain}.key;
           };
-          settings = {
-            preferredSeeds = [ ];
-            node = {
-              relay = "always";
-              seedingPolicy = {
-                default = "allow";
-                scope = "all";
-              };
+        };
+        settings = {
+          preferredSeeds = [ ];
+          node = {
+            relay = "always";
+            seedingPolicy = {
+              default = "allow";
+              scope = "all";
             };
           };
         };
+      };
 
-        services.nginx = {
-          enable = true;
-        };
-
-        networking.firewall.allowedTCPPorts = [ 443 ];
+      services.nginx = {
+        enable = true;
       };
 
+      networking.firewall.allowedTCPPorts = [ 443 ];
+    };
+
     alice = {
       imports = [ commonHostConfig ];
     };
