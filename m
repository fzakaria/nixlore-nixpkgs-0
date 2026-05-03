From: "Arian van Putten" <arian@arianvp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/spire: add http_challenge attestation
Date: Sun, 03 May 2026 14:13:32 +0000
Message-ID: <516120.patch.d070cc3062e6@nixpkgs.nixlore.dev>
In-Reply-To: <516120@nixpkgs.nixlore.dev>
References: <516120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516120/commits/d070cc3062e6ca0b4df395ef2246ff6dfc7bf06e
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../security/spire/agent-http-challenge.nix   | 82 +++++++++++++++++++
 .../modules/services/security/spire/agent.nix |  5 +-
 .../services/security/spire/server.nix        | 55 +++++++++++++
 nixos/tests/spire.nix                         | 42 +++++++++-
 4 files changed, 182 insertions(+), 2 deletions(-)
 create mode 100644 nixos/modules/services/security/spire/agent-http-challenge.nix

diff --git a/nixos/modules/services/security/spire/agent-http-challenge.nix b/nixos/modules/services/security/spire/agent-http-challenge.nix
new file mode 100644
index 000000000000..422b06f302a3
--- /dev/null
+++ b/nixos/modules/services/security/spire/agent-http-challenge.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+let
+  format = pkgs.formats.hcl1 { };
+  cfg = config.services.spire.agent;
+  http_challenge = cfg.settings.plugins.NodeAttestor.http_challenge;
+in
+{
+  options.services.spire.agent = {
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      description = ''
+        Whether to open the firewall for `services.spire.agent.settings.plugins.NodeAttestor.http_challenge.plugin_data.port`.
+      '';
+      default = false;
+    };
+
+    settings.plugins.NodeAttestor.http_challenge = lib.mkOption {
+      default = null;
+      description = ''
+        The `http_challenge` plugin handshakes via http to ensure the agent is
+        running on a valid dns name.
+
+        Must be used in conjunction with the server-side `http_challenge` plugin.
+        See [the plugin documentation](https://github.com/spiffe/spire/blob/main/doc/plugin_agent_nodeattestor_http_challenge.md).
+      '';
+      type = lib.types.nullOr (
+        lib.types.submodule {
+          freeformType = format.type;
+          options.plugin_data = lib.mkOption {
+            default = { };
+            description = "Plugin data for the http_challenge NodeAttestor.";
+            type = lib.types.submodule {
+              freeformType = format.type;
+              options = {
+                hostname = lib.mkOption {
+                  type = lib.types.nullOr lib.types.str;
+                  default = null;
+                  description = ''
+                    Hostname to use for handshaking. If unset, it will be automatically detected.
+                  '';
+                };
+                agentname = lib.mkOption {
+                  type = lib.types.str;
+                  default = "default";
+                  description = ''
+                    Name of this agent on the host. Useful if you have multiple agents bound to
+                    different spire servers on the same host and sharing the same port.
+                  '';
+                };
+                port = lib.mkOption {
+                  type = lib.types.nullOr lib.types.port;
+                  default = null;
+                  description = ''
+                    The port to listen on. If unspecified, a random value will be used.
+                  '';
+                };
+                advertised_port = lib.mkOption {
+                  type = lib.types.nullOr lib.types.port;
+                  default = null;
+                  description = ''
+                    The port to tell the server to call back on. Defaults to `port`.
+                  '';
+                };
+              };
+            };
+          };
+        }
+      );
+    };
+  };
+
+  config = lib.mkIf (cfg.enable && http_challenge != null) {
+    networking.firewall.allowedTCPPorts = lib.mkIf (
+      cfg.openFirewall && http_challenge.plugin_data.port != null
+    ) [ http_challenge.plugin_data.port ];
+  };
+}
diff --git a/nixos/modules/services/security/spire/agent.nix b/nixos/modules/services/security/spire/agent.nix
index 5a5d1112b448..d3a9043e3a55 100644
--- a/nixos/modules/services/security/spire/agent.nix
+++ b/nixos/modules/services/security/spire/agent.nix
@@ -125,7 +125,10 @@ in
     };
 
   };
-  imports = [ ./agent-tpm.nix ];
+  imports = [
+    ./agent-tpm.nix
+    ./agent-http-challenge.nix
+  ];
 
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
diff --git a/nixos/modules/services/security/spire/server.nix b/nixos/modules/services/security/spire/server.nix
index 53e232988450..82326d60015d 100644
--- a/nixos/modules/services/security/spire/server.nix
+++ b/nixos/modules/services/security/spire/server.nix
@@ -87,6 +87,61 @@ in
                       }
                     );
                   };
+                  options.http_challenge = lib.mkOption {
+                    default = null;
+                    description = ''
+                      The `http_challenge` plugin handshakes via http to ensure the agent is
+                      running on a valid dns name.
+
+                      See [the plugin documentation](https://github.com/spiffe/spire/blob/main/doc/plugin_server_nodeattestor_http_challenge.md).
+                    '';
+                    type = lib.types.nullOr (
+                      lib.types.submodule {
+                        freeformType = format.type;
+                        options.plugin_data = lib.mkOption {
+                          default = { };
+                          description = "Plugin data for the http_challenge NodeAttestor.";
+                          type = lib.types.submodule {
+                            freeformType = format.type;
+                            options = {
+                              allowed_dns_patterns = lib.mkOption {
+                                type = lib.types.listOf lib.types.str;
+                                default = [ ];
+                                example = [ ''p[0-9]\.example\.com'' ];
+                                description = ''
+                                  A list of regular expressions to match to the hostname being attested.
+                                  If none match, attestation will fail. If unset, all hostnames are allowed.
+                                '';
+                              };
+                              required_port = lib.mkOption {
+                                type = lib.types.nullOr lib.types.port;
+                                default = null;
+                                description = ''
+                                  Set to a port number to require clients to listen only on that port.
+                                  If unset, all port numbers are allowed.
+                                '';
+                              };
+                              allow_non_root_ports = lib.mkOption {
+                                type = lib.types.bool;
+                                default = true;
+                                description = ''
+                                  Set to true to allow ports >= 1024 to be used by the agents with the advertised_port.
+                                '';
+                              };
+                              tofu = lib.mkOption {
+                                type = lib.types.bool;
+                                default = true;
+                                description = ''
+                                  Trust on first use of the successful challenge. Can only be disabled
+                                  if allow_non_root_ports=false or required_port < 1024.
+                                '';
+                              };
+                            };
+                          };
+                        };
+                      }
+                    );
+                  };
                 };
               };
             };
diff --git a/nixos/tests/spire.nix b/nixos/tests/spire.nix
index 71a6794067a7..47162c74e8f6 100644
--- a/nixos/tests/spire.nix
+++ b/nixos/tests/spire.nix
@@ -1,4 +1,4 @@
-{ pkgs, ... }:
+{ pkgs, lib, ... }:
 let
   trustDomain = "example.com";
 
@@ -138,6 +138,10 @@ in
               };
               NodeAttestor.join_token.plugin_data = { };
               NodeAttestor.tpm.plugin_data.ca_path = "/etc/spire/server/certs";
+              NodeAttestor.http_challenge.plugin_data = {
+                required_port = 8080;
+                allowed_dns_patterns = [ ''^[a-zA-Z]+\.${lib.escapeRegex trustDomain}$'' ];
+              };
             };
           };
         };
@@ -157,6 +161,30 @@ in
 
     tpmAgent = tpmAgent;
     tpmSelectorAgent = tpmAgent;
+
+    httpChallengeAllowedAgent =
+      { config, ... }:
+      {
+        imports = [ agent ];
+        networking.domain = trustDomain;
+        services.spire.agent.openFirewall = true;
+        services.spire.agent.settings.plugins.NodeAttestor.http_challenge.plugin_data = {
+          port = 8080;
+          hostname = config.networking.fqdn;
+        };
+      };
+
+    httpChallengeRejectedAgent =
+      { config, ... }:
+      {
+        imports = [ agent ];
+        networking.domain = "invalid";
+        services.spire.agent.openFirewall = true;
+        services.spire.agent.settings.plugins.NodeAttestor.http_challenge.plugin_data = {
+          port = 8080;
+          hostname = config.networking.fqdn;
+        };
+      };
   };
 
   testScript =
@@ -196,6 +224,11 @@ in
         server.succeed(f"spire-server entry create -socketPath ${adminSocket} -selector '{selector}' -parentID '{parent_id}' -spiffeID '{spiffe_id}'")
 
 
+      def provision_http_challenge(agent):
+        hostname = agent.succeed("hostname --fqdn").strip()
+        return f"spiffe://${trustDomain}/spire/agent/http_challenge/{hostname}"
+
+
       def test_agent(name, agent_node, provision_fn):
         workload_spiffe_id = f"spiffe://${trustDomain}/{name}/workload"
         with subtest(f"Setup SPIRE agent with {name} attestation"):
@@ -223,6 +256,13 @@ in
       test_agent("join_token", agent, provision_join_token)
       test_agent("tpm", tpmAgent, provision_tpm)
       test_agent("tpm-selector", tpmSelectorAgent, provision_tpm_selector)
+      test_agent("http_challenge_allowed", httpChallengeAllowedAgent, provision_http_challenge)
+
+      with subtest("http_challenge: agent with hostname not matching allowed_dns_patterns is rejected"):
+        provision_trust_bundle(httpChallengeRejectedAgent)
+        httpChallengeRejectedAgent.wait_for_unit("spire-agent.service")
+        httpChallengeRejectedAgent.wait_for_console_text("the requested hostname is not allowed to connect")
+        httpChallengeRejectedAgent.fail("spire-agent healthcheck -socketPath $SPIFFE_ENDPOINT_SOCKET")
 
     '';
 }
