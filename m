From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.molly-brown: replace /tmp with StateDirectory
Date: Mon, 10 Nov 2025 10:39:22 +0000
Message-ID: <460312.patch.01e21c066c20@nixpkgs.nixlore.dev>
In-Reply-To: <460312@nixpkgs.nixlore.dev>
References: <460312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460312/commits/01e21c066c2006aa13f411ef3fa9b92d682ae061
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because /tmp isolation was causing this test to fail.
---
 nixos/tests/molly-brown.nix | 30 +++++++++++++++++-------------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/nixos/tests/molly-brown.nix b/nixos/tests/molly-brown.nix
index 0d1d59beb874..9e508316d972 100644
--- a/nixos/tests/molly-brown.nix
+++ b/nixos/tests/molly-brown.nix
@@ -14,6 +14,7 @@ in
       let
         inherit (config.networking) hostName;
         cfg = config.services.molly-brown;
+        openssl = pkgs.lib.getExe pkgs.openssl;
       in
       {
 
@@ -47,22 +48,25 @@ in
 
         services.molly-brown = {
           enable = true;
-          docBase = "/tmp/docs";
-          certPath = "/tmp/cert.pem";
-          keyPath = "/tmp/key.pem";
+          docBase = "/var/lib/molly-brown/docs";
+          certPath = "/var/lib/molly-brown/cert.pem";
+          keyPath = "/var/lib/molly-brown/key.pem";
         };
 
-        systemd.services.molly-brown.preStart = ''
-          ${pkgs.openssl}/bin/openssl genrsa -out "/tmp/key.pem"
-          ${pkgs.openssl}/bin/openssl req -new \
-            -subj "/CN=${config.networking.hostName}" \
-            -key "/tmp/key.pem" -out /tmp/request.pem
-          ${pkgs.openssl}/bin/openssl x509 -req -days 3650 \
-            -in /tmp/request.pem -signkey "/tmp/key.pem" -out "/tmp/cert.pem"
+        systemd.services.molly-brown = {
+          serviceConfig.StateDirectory = "molly-brown";
+          preStart = ''
+            ${openssl} genrsa -out "$STATE_DIRECTORY/key.pem"
+            ${openssl} req -new \
+              -subj "/CN=${hostName}" \
+              -key "$STATE_DIRECTORY/key.pem" -out "$STATE_DIRECTORY/request.pem"
+            ${openssl} x509 -req -days 3650 \
+              -in "$STATE_DIRECTORY/request.pem" -signkey "$STATE_DIRECTORY/key.pem" -out "$STATE_DIRECTORY/cert.pem"
 
-          mkdir -p "${cfg.settings.DocBase}"
-          echo "${testString}" > "${cfg.settings.DocBase}/test.gmi"
-        '';
+            mkdir -p "${cfg.settings.DocBase}"
+            echo "${testString}" > "${cfg.settings.DocBase}/test.gmi"
+          '';
+        };
       };
   };
   testScript = ''
