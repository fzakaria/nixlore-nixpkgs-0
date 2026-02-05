From: "Ashley Mensah" <ashleyamo982@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] nixos/netbird: update server documentation
Date: Thu, 05 Feb 2026 18:04:05 +0000
Message-ID: <487367.patch.bd036e541728@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367/commits/bd036e541728525f69eb6d9c59768daba70c2cbf
X-GitHub-Login: shuuri-labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rewrite server.md to cover the expanded module options:
- Add relay server quickstart alongside existing Coturn example
- Add relay vs Coturn comparison table
- Simplify embedded IDP docs (use freeform settings, not dedicated options)
- Add database backend section (PostgreSQL example)
- Show relay TLS via extraOptions instead of dedicated TLS options
- Add complete self-hosted example with relay + ACME
---
 .../services/networking/netbird/server.md     | 176 +++++++++++++++++-
 1 file changed, 173 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/netbird/server.md b/nixos/modules/services/networking/netbird/server.md
index 1de251b80109..a7efc9233e50 100644
--- a/nixos/modules/services/networking/netbird/server.md
+++ b/nixos/modules/services/networking/netbird/server.md
@@ -4,9 +4,11 @@ NetBird is a VPN built on top of WireGuard® making it easy to create secure pri
 
 ## Quickstart {#module-services-netbird-server-quickstart}
 
-To fully setup Netbird as a self-hosted server, we need both a Coturn server and an identity provider, the list of supported SSOs and their setup are available [on Netbird's documentation](https://docs.netbird.io/selfhosted/selfhosted-guide#step-3-configure-identity-provider-idp).
+To fully setup Netbird as a self-hosted server, you need an identity provider (or use the embedded IDP) and either a Coturn server or the modern relay server. The list of supported SSOs and their setup are available [on Netbird's documentation](https://docs.netbird.io/selfhosted/selfhosted-guide#step-3-configure-identity-provider-idp).
 
-There are quite a few settings that need to be passed to Netbird for it to function, and a minimal config looks like :
+### Minimal Configuration with Coturn {#module-services-netbird-server-quickstart-coturn}
+
+This is the traditional setup using Coturn as the TURN server:
 
 ```nix
 {
@@ -19,7 +21,6 @@ There are quite a few settings that need to be passed to Netbird for it to funct
 
     coturn = {
       enable = true;
-
       passwordFile = "/path/to/a/secret/password";
     };
 
@@ -42,3 +43,172 @@ There are quite a few settings that need to be passed to Netbird for it to funct
   };
 }
 ```
+
+### Modern Setup with Relay Server {#module-services-netbird-server-quickstart-relay}
+
+NetBird v0.28+ introduced a modern relay server that replaces Coturn with better performance and simpler configuration. The relay server includes an embedded STUN server.
+
+```nix
+{
+  services.netbird.server = {
+    enable = true;
+
+    domain = "netbird.example.selfhosted";
+
+    enableNginx = true;
+
+    # Use the modern relay instead of Coturn
+    useRelay = true;
+    relayAuthSecretFile = "/run/secrets/relay-auth";
+
+    management = {
+      oidcConfigEndpoint = "https://sso.example.selfhosted/oauth2/openid/netbird/.well-known/openid-configuration";
+    };
+  };
+}
+```
+
+## Relay vs Coturn {#module-services-netbird-server-relay-vs-coturn}
+
+| Feature | Relay Server | Coturn |
+|---------|--------------|--------|
+| Protocol | WebSocket/HTTP(S) | TURN (UDP/TCP) |
+| Firewall | Single port (443) | Multiple ports + UDP range |
+| Setup | Simple | More complex |
+| Embedded STUN | Yes | No (separate config) |
+| Performance | Optimized for NetBird | General-purpose |
+
+**Recommendation:** Use the relay server for new deployments. Only use Coturn if you have specific requirements for standard TURN protocol compatibility.
+
+## Embedded Identity Provider {#module-services-netbird-server-embedded-idp}
+
+NetBird supports an embedded identity provider for simplified deployments that don't require an external SSO. Enable it with `idp.embedded.enable`, then customize via the freeform `settings` option:
+
+```nix
+{
+  services.netbird.server.management = {
+    enable = true;
+    domain = "netbird.example.com";
+    turnDomain = "netbird.example.com";
+
+    idp.embedded.enable = true;
+
+    settings = {
+      ProviderConfig = {
+        Owner = {
+          Email = "admin@example.com";
+          Username = "admin";
+          # Generate with: htpasswd -bnBC 10 "" 'your-password' | tr -d ':\n'
+          Password._secret = "/run/secrets/admin-password-hash";
+        };
+      };
+    };
+  };
+}
+```
+
+## Database Backends {#module-services-netbird-server-database}
+
+By default, the management server uses SQLite. For larger deployments, PostgreSQL or MySQL is recommended.
+
+### PostgreSQL {#module-services-netbird-server-database-postgres}
+
+```nix
+{
+  services.netbird.server.management = {
+    store = {
+      engine = "postgres";
+      postgres.dsnFile = "/run/secrets/postgres-dsn";
+    };
+  };
+
+  # Example DSN file content:
+  # postgres://netbird:password@localhost:5432/netbird?sslmode=disable
+
+  services.postgresql = {
+    enable = true;
+    ensureDatabases = [ "netbird" ];
+    ensureUsers = [
+      {
+        name = "netbird";
+        ensureDBOwnership = true;
+      }
+    ];
+  };
+}
+```
+
+## Relay Server Configuration {#module-services-netbird-server-relay-config}
+
+The relay server can be configured independently. Advanced TLS settings (Let's Encrypt, custom certificates) can be passed via `extraOptions`:
+
+```nix
+{
+  services.netbird.server.relay = {
+    enable = true;
+    exposedAddress = "rels://relay.example.com:443";
+    authSecretFile = "/run/secrets/relay-auth";
+
+    stun = {
+      enable = true;
+      ports = [ 3478 ];
+    };
+
+    openFirewall = true;
+
+    # For direct TLS (without nginx reverse proxy):
+    extraOptions = [
+      "--tls-cert-file"
+      "/path/to/cert.pem"
+      "--tls-key-file"
+      "/path/to/key.pem"
+    ];
+  };
+}
+```
+
+## Complete Self-Hosted Example {#module-services-netbird-server-complete-example}
+
+Here's a complete example using the modern relay server with an external identity provider:
+
+```nix
+{ config, ... }:
+
+{
+  services.netbird.server = {
+    enable = true;
+    domain = "netbird.example.com";
+    enableNginx = true;
+
+    useRelay = true;
+    relayAuthSecretFile = "/run/secrets/netbird/relay-auth";
+
+    management = {
+      oidcConfigEndpoint = "https://auth.example.com/.well-known/openid-configuration";
+
+      settings = {
+        DataStoreEncryptionKey._secret = "/run/secrets/netbird/encryption-key";
+      };
+    };
+
+    dashboard.settings = {
+      AUTH_AUTHORITY = "https://auth.example.com";
+      AUTH_CLIENT_ID = "netbird-dashboard";
+    };
+  };
+
+  # Configure Nginx with ACME
+  services.nginx.virtualHosts."netbird.example.com" = {
+    enableACME = true;
+    forceSSL = true;
+  };
+
+  security.acme = {
+    acceptTerms = true;
+    defaults.email = "admin@example.com";
+  };
+
+  # Open firewall for STUN (relay handles the rest via nginx)
+  networking.firewall.allowedUDPPorts = [ 3478 ];
+}
+```
