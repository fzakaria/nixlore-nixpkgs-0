From: "byte-sized-emi" <emilia.git@byte-sized.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/cloudflared: add matchSNItoHost and http2Origin options
Date: Sun, 22 Feb 2026 16:50:44 +0000
Message-ID: <493082.patch.7cdfd19639c2@nixpkgs.nixlore.dev>
In-Reply-To: <493082@nixpkgs.nixlore.dev>
References: <493082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493082/commits/7cdfd19639c21ec2088977c6cc3cac8e3013093f
X-GitHub-Login: byte-sized-emi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/cloudflared.nix       | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
index bfa624986d35..ecd9fe79e623 100644
--- a/nixos/modules/services/networking/cloudflared.nix
+++ b/nixos/modules/services/networking/cloudflared.nix
@@ -92,6 +92,31 @@ let
       '';
     };
 
+    matchSNItoHost = lib.mkOption {
+      type = with lib.types; nullOr bool;
+      default = null;
+      example = "true";
+      description = ''
+        When true, cloudflared will automatically set the Server Name Indication (SNI) during the TLS handshake to the hostname of the incoming request.
+
+        This setting is useful when directing traffic to entry points that host multiple services and rely on SNI to route requests or present the correct certificate.
+        It eliminates the need to explicitly configure originServerName for individual services when using wildcard routing.
+      '';
+    };
+
+    http2Origin = lib.mkOption {
+      type = with lib.types; nullOr bool;
+      default = null;
+      example = "true";
+      description = ''
+        When false (default), cloudflared will connect to your origin with HTTP/1.1.
+
+        When true, cloudflared will attempt to connect to your origin server using HTTP/2.0 instead of HTTP/1.1.
+        HTTP/2.0 is a faster protocol for high traffic origins but requires you to deploy an SSL certificate on the origin.
+        We recommend using this setting in conjunction with noTLSVerify so that you can use a self-signed certificate.
+      '';
+    };
+
     caPool = lib.mkOption {
       type = with lib.types; nullOr (either str path);
       default = null;
