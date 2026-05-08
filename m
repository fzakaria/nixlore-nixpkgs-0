From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/oauth2-proxy: add trustedProxyIP option and warning when it is not set in combination with reverseProxy
Date: Fri, 08 May 2026 22:52:56 +0000
Message-ID: <518211.patch.52fd7bf87ee8@nixpkgs.nixlore.dev>
In-Reply-To: <518211@nixpkgs.nixlore.dev>
References: <518211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518211/commits/52fd7bf87ee83b5c86dadfb4fde4c6cfbaab4027
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/security/oauth2-proxy.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/nixos/modules/services/security/oauth2-proxy.nix b/nixos/modules/services/security/oauth2-proxy.nix
index a691bd03a77c..756857524f14 100644
--- a/nixos/modules/services/security/oauth2-proxy.nix
+++ b/nixos/modules/services/security/oauth2-proxy.nix
@@ -55,6 +55,7 @@ let
       pass-basic-auth = passBasicAuth;
       pass-host-header = passHostHeader;
       reverse-proxy = reverseProxy;
+      trusted-proxy-ip = trustedProxyIP;
       proxy-prefix = proxyPrefix;
       profile-url = profileURL;
       oidc-issuer-url = oidcIssuerUrl;
@@ -495,6 +496,16 @@ in
       '';
     };
 
+    trustedProxyIP = lib.mkOption {
+      type = with lib.types; listOf str;
+      default = [ ];
+      description = ''
+        List of IPs or CIDR ranges allowed to supply X-Forwarded-* headers when reverseProxy is enabled.
+        If not set, OAuth2 Proxy preserves backwards compatibility by trusting all source IPs (0.0.0.0/0, ::/0) and logs a warning at startup.
+        Configure this to your reverse proxy addresses to prevent forwarded header spoofing.
+      '';
+    };
+
     proxyPrefix = lib.mkOption {
       type = lib.types.str;
       default = "/oauth2";
@@ -618,6 +629,13 @@ in
       }
     ];
 
+    warnings = lib.mkIf (cfg.reverseProxy -> cfg.trustedProxyIP == [ ]) [
+      ''
+        When config.services.oauth2-proxy.reverseProxy is enabled, configure config.services.oauth2-proxy.trustedProxyIP to the IPs or CIDR range(s) of the reverse proxies that are allowed to send X-Forwarded-* headers.
+        If you leave it unset, OAuth2 Proxy currently trusts all source IPs for backwards compatibility, which means a client that can reach OAuth2 Proxy directly may be able to spoof forwarded headers.
+      ''
+    ];
+
     users.users.oauth2-proxy = {
       description = "OAuth2 Proxy";
       isSystemUser = true;
