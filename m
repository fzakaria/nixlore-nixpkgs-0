From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: add ECH options and config gen support
Date: Mon, 12 Oct 2026 07:17:29 +0000
Message-ID: <573085.patch.42ee16ffa292@nixpkgs.nixlore.dev>
In-Reply-To: <573085@nixpkgs.nixlore.dev>
References: <573085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573085/commits/42ee16ffa292dad5a0c360a7ca02a022b06351d2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows passing an ECH config file or having one generated with a given
public name. This allows encryption of the inner Client Hello that
contains the final destination.
---
 .../services/web-servers/nginx/default.nix    | 66 +++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 7a0773e38514..b3df07a74e6f 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -253,6 +253,10 @@ let
               ssl_prefer_server_ciphers off;
             ''}
 
+            ${optionalString cfg.encryptedClientHello.enable ''
+              ssl_ech_file ${cfg.encryptedClientHello.configFile};
+            ''}
+
             ${optionalString cfg.recommendedBrotliSettings ''
               brotli on;
               brotli_static on;
@@ -647,6 +651,43 @@ in
         '';
       };
 
+      encryptedClientHello = {
+        enable = mkEnableOption "Encrypted Client Hello extension for TLS 1.3";
+
+        configFile = mkOption {
+          type = types.pathWith { inStore = false; };
+          default = "/var/lib/nginx/ech.pem";
+          example = "/run/keys/nginx.ech.pem";
+          description = ''
+            Path to the file containing both private key and ECHConfig in PEM
+            format.
+
+            This file will be generated if it does not exist and
+            {option}`services.nginx.encryptedClientHello.publicName` is set.
+
+            ::: {.info}
+            The `ECHConfig` value must be published into a HTTPS resource
+            record ([RFC 9460]) so clients can retrieve it before setting up
+            the TLS socket.
+            :::
+
+            [RFC 9460](https://www.rfc-editor.org/info/rfc9460/)
+          '';
+        };
+
+        publicName = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          example = "ech.example.com";
+          description = ''
+            Public name advertised in the ECHConfig.
+
+            This name is visible in the outer ClientHello. This is not
+            necessarily the hostname of the requested website.
+          '';
+        };
+      };
+
       recommendedOptimisation = mkOption {
         default = false;
         type = types.bool;
@@ -1571,6 +1612,28 @@ in
         stopIfChanged = false;
         preStart = ''
           ${cfg.preStart}
+
+          ${lib.optionalString cfg.encryptedClientHello.enable ''
+            if [ ! -e "${cfg.encryptedClientHello.configFile}" ]; then
+              ${
+                if (cfg.encryptedClientHello.publicName != null) then
+                  ''
+                    (
+                      umask 077
+                      ${lib.getExe pkgs.openssl_4_0} ech \
+                        -public_name "${cfg.encryptedClientHello.publicName}" \
+                        -out "${cfg.encryptedClientHello.configFile}"
+                    )
+                  ''
+                else
+                  ''
+                    echo "ECH config file at ${cfg.encryptedClientHello.configFile} is missing and cannot be generated because `publicName` is not set." >&2
+                    exit 1
+                  ''
+              }
+            fi
+          ''}
+
           ${execCommand} -t
         '';
 
@@ -1595,6 +1658,9 @@ in
           # Logs directory and mode
           LogsDirectory = "nginx";
           LogsDirectoryMode = "0750";
+          # State directory and mode
+          StateDirectory = "nginx";
+          StateDirectoryMode = "0700";
           # Proc filesystem
           ProcSubset = "pid";
           ProtectProc = "invisible";
