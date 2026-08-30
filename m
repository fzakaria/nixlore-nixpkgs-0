From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/headplane: add server.proxy_auth option
Date: Sun, 30 Aug 2026 13:50:01 +0000
Message-ID: <558042.patch.14d7d8501c04@nixpkgs.nixlore.dev>
In-Reply-To: <558042@nixpkgs.nixlore.dev>
References: <558042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558042/commits/14d7d8501c04516724767150353335df8653cc75
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/headplane.nix | 99 +++++++++++++++++++
 1 file changed, 99 insertions(+)

diff --git a/nixos/modules/services/networking/headplane.nix b/nixos/modules/services/networking/headplane.nix
index 7285accb5962..90167b22cb50 100644
--- a/nixos/modules/services/networking/headplane.nix
+++ b/nixos/modules/services/networking/headplane.nix
@@ -120,6 +120,93 @@ in
                   example = "/var/lib/headplane";
                 };
 
+                proxy_auth = mkOption {
+                  type = types.nullOr (
+                    types.submodule {
+                      options = {
+                        enabled = mkEnableOption ''
+                          delegating Headplane authentication to a trusted reverse proxy
+                          instead of logging in through Headplane directly. Identity
+                          headers are only trusted on requests whose client IP matches
+                          `allowed_cidrs`; all Headscale API calls then use
+                          `headscale.api_key_path`
+                        '';
+
+                        allowed_cidrs = mkOption {
+                          type = types.listOf types.str;
+                          default = [
+                            "127.0.0.1/32"
+                            "::1/128"
+                          ];
+                          description = ''
+                            Client CIDRs allowed to authenticate via the configured proxy
+                            headers.
+                          '';
+                          example = [ "10.0.0.0/8" ];
+                        };
+
+                        trusted_proxy_cidrs = mkOption {
+                          type = types.listOf types.str;
+                          default = [
+                            "127.0.0.1/32"
+                            "::1/128"
+                          ];
+                          description = ''
+                            Direct proxy CIDRs trusted to supply `ip_header`.
+                          '';
+                          example = [ "127.0.0.1/32" ];
+                        };
+
+                        ip_header = mkOption {
+                          type = types.nullOr types.str;
+                          default = null;
+                          description = ''
+                            Header containing the original client IP, such as
+                            `X-Forwarded-For` or `X-Real-IP`. Only read when the direct
+                            socket peer matches `trusted_proxy_cidrs`.
+                          '';
+                          example = "X-Forwarded-For";
+                        };
+
+                        user_header = mkOption {
+                          type = types.str;
+                          default = "Remote-User";
+                          description = ''
+                            Header containing the stable authenticated user identity.
+                          '';
+                          example = "Remote-User";
+                        };
+
+                        email_header = mkOption {
+                          type = types.nullOr types.str;
+                          default = null;
+                          description = "Optional header containing the authenticated user's email address.";
+                          example = "Remote-Email";
+                        };
+
+                        name_header = mkOption {
+                          type = types.nullOr types.str;
+                          default = null;
+                          description = "Optional header containing the authenticated user's display name.";
+                          example = "Remote-Name";
+                        };
+
+                        picture_header = mkOption {
+                          type = types.nullOr types.str;
+                          default = null;
+                          description = "Optional header containing the authenticated user's profile picture URL.";
+                          example = "Remote-Picture";
+                        };
+                      };
+                    }
+                  );
+                  default = null;
+                  description = ''
+                    Delegate Headplane authentication to a trusted reverse proxy. See the
+                    upstream [Proxy Authentication docs](https://github.com/tale/headplane/blob/main/docs/features/proxy-auth.md).
+                  '';
+                };
+
               };
             };
             default = { };
@@ -445,6 +532,18 @@ in
           services.headplane.settings.headscale.api_key_path must be set when the agent is enabled.
         '';
       }
+      {
+        assertion =
+          cfg.settings.server.proxy_auth == null
+          || !cfg.settings.server.proxy_auth.enabled
+          || cfg.settings.headscale.api_key_path != null;
+        message = ''
+          services.headplane.settings.headscale.api_key_path must be set
+          when services.headplane.settings.server.proxy_auth.enabled is true.
+          Proxy authentication requires a Headscale API key to make Headscale
+          API calls on behalf of proxy-authenticated users.
+        '';
+      }
     ];
 
     environment = {
