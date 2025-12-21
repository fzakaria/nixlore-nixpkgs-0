From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/vaultwarden: enable TLS
Date: Sun, 21 Dec 2025 12:55:48 +0000
Message-ID: <472563.rc2637806124@nixpkgs.nixlore.dev>
In-Reply-To: <472563.rc2636669034@nixpkgs.nixlore.dev>
References: <472563@nixpkgs.nixlore.dev> <472563.rc2636669034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472563#discussion_r2637806124
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vaultwarden.nix b/nixos/tests/vaultwarden.nix
> @@ -90,6 +90,13 @@ let
>  
>                driver.find_element(By.XPATH, "//button[contains(., 'Save')]").click()
>              '';
> +

e.g. this works:

A full ACME cycle probably isn't helpful, but using the snakeoil certificates seems good.

```diff
diff --git a/nixos/tests/vaultwarden.nix b/nixos/tests/vaultwarden.nix
index 17e004f933..c7b520c5ba 100644
--- a/nixos/tests/vaultwarden.nix
+++ b/nixos/tests/vaultwarden.nix
@@ -8,6 +8,7 @@
 # The same tests should work without modification on the official bitwarden server, if we ever package that.

 let
+  certs = import ./common/acme/server/snakeoil-certs.nix;
   makeVaultwardenTest =
     name:
     {
@@ -90,13 +91,6 @@

               driver.find_element(By.XPATH, "//button[contains(., 'Save')]").click()
             '';
-
-        # Generate test certificates
-        cert = pkgs.runCommand "selfSignedCerts" { nativeBuildInputs = [ pkgs.openssl ]; } ''
-          openssl req -x509 -newkey rsa:4096 -keyout key.pem -out cert.pem -nodes -subj '/CN=server' -days 36500
-          mkdir -p $out
-          cp key.pem cert.pem $out
-        '';
       in
       {
         inherit name;
@@ -156,6 +150,7 @@
               .${backend}

               {
+                networking.hosts."::1" = [ certs.domain ];
                 services.vaultwarden = {
                   enable = true;
                   dbBackend = backend;
@@ -166,9 +161,9 @@
                 };
                 services.nginx = {
                   enable = true;
-                  virtualHosts."server" = {
-                    sslCertificate = "${cert}/cert.pem";
-                    sslCertificateKey = "${cert}/key.pem";
+                  virtualHosts."${certs.domain}" = {
+                    sslCertificate = certs.${certs.domain}.cert;
+                    sslCertificateKey = certs.${certs.domain}.key;
                     enableACME = false;
                     forceSSL = true;
                     locations."/" = {
@@ -192,10 +187,11 @@
         }
         // lib.optionalAttrs withClient {
           client =
-            { pkgs, config, ... }:
+            { nodes, pkgs, config, ... }:
             {
+              networking.hosts."${nodes.server.networking.primaryIPAddress}" = [ certs.domain ];
               environment.systemPackages = [ pkgs.bitwarden-cli ];
-              security.pki.certificateFiles = [ "${cert}/cert.pem" ];
+              security.pki.certificateFiles = [ certs.ca.cert ];
             };
         };

@@ -211,7 +207,7 @@
               server.wait_for_open_port(443)

               with subtest("configure the cli"):
-                  client.succeed("bw --nointeraction config server https://server")
+                  client.succeed("bw --nointeraction config server https://${certs.domain}")

               with subtest("can't login to nonexistent account"):
                   client.fail(
```
