From: "Arian van Putten" <arian@arianvp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/spire: move common values into one place
Date: Sun, 03 May 2026 14:13:31 +0000
Message-ID: <516120.patch.51bb836e69da@nixpkgs.nixlore.dev>
In-Reply-To: <516120@nixpkgs.nixlore.dev>
References: <516120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516120/commits/51bb836e69da286898d8f84fa17f2eed7388dfaf
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/spire.nix | 55 +++++++++++++++++--------------------------
 1 file changed, 21 insertions(+), 34 deletions(-)

diff --git a/nixos/tests/spire.nix b/nixos/tests/spire.nix
index f7f915c18fd5..71a6794067a7 100644
--- a/nixos/tests/spire.nix
+++ b/nixos/tests/spire.nix
@@ -53,6 +53,23 @@ let
         group = "workload";
       };
       users.groups.workload = { };
+
+      services.spire.agent = {
+        enable = true;
+        settings = {
+          agent = {
+            trust_domain = trustDomain;
+            server_address = "server.${trustDomain}";
+            trust_bundle_format = "pem";
+            trust_bundle_path = "$CREDENTIALS_DIRECTORY/spire.trust_bundle";
+          };
+          plugins = {
+            KeyManager.memory.plugin_data = { };
+            WorkloadAttestor.systemd.plugin_data = { };
+            WorkloadAttestor.unix.plugin_data = { };
+          };
+        };
+      };
     };
 
   tpmAgent =
@@ -96,23 +113,7 @@ let
 
       environment.systemPackages = [ pkgs.spire-tpm-plugin ];
 
-      services.spire.agent = {
-        enable = true;
-        settings = {
-          agent = {
-            trust_domain = trustDomain;
-            server_address = "server.${trustDomain}";
-            trust_bundle_format = "pem";
-            trust_bundle_path = "$CREDENTIALS_DIRECTORY/spire.trust_bundle";
-          };
-          plugins = {
-            KeyManager.memory.plugin_data = { };
-            NodeAttestor.tpm.plugin_data = { };
-            WorkloadAttestor.systemd.plugin_data = { };
-            WorkloadAttestor.unix.plugin_data = { };
-          };
-        };
-      };
+      services.spire.agent.settings.plugins.NodeAttestor.tpm.plugin_data = { };
     };
 in
 {
@@ -148,23 +149,9 @@ in
       virtualisation.credentials."spire.join_token".source = "./join_token";
       systemd.services.spire-agent.serviceConfig.ImportCredential = [ "spire.join_token" ];
 
-      services.spire.agent = {
-        enable = true;
-        settings = {
-          agent = {
-            trust_domain = trustDomain;
-            server_address = "server.${trustDomain}";
-            join_token_file = "$CREDENTIALS_DIRECTORY/spire.join_token";
-            trust_bundle_format = "pem";
-            trust_bundle_path = "$CREDENTIALS_DIRECTORY/spire.trust_bundle";
-          };
-          plugins = {
-            KeyManager.memory.plugin_data = { };
-            NodeAttestor.join_token.plugin_data = { };
-            WorkloadAttestor.systemd.plugin_data = { };
-            WorkloadAttestor.unix.plugin_data = { };
-          };
-        };
+      services.spire.agent.settings = {
+        agent.join_token_file = "$CREDENTIALS_DIRECTORY/spire.join_token";
+        plugins.NodeAttestor.join_token.plugin_data = { };
       };
     };
 
