From: "Arian van Putten" <arian@arianvp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/spire: update descriptions to match docs
Date: Mon, 27 Apr 2026 13:21:34 +0000
Message-ID: <514026.patch.89952b521ac9@nixpkgs.nixlore.dev>
In-Reply-To: <514026@nixpkgs.nixlore.dev>
References: <514026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514026/commits/89952b521ac9b161f3d7cfe57b96c9a78ea26ca2
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copied the descriptions verbatim from upstream
---
 nixos/modules/services/security/spire/agent.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/security/spire/agent.nix b/nixos/modules/services/security/spire/agent.nix
index 2d81c932bd34..b1b6815d6d5a 100644
--- a/nixos/modules/services/security/spire/agent.nix
+++ b/nixos/modules/services/security/spire/agent.nix
@@ -26,28 +26,28 @@ in
           agent = {
             trust_domain = lib.mkOption {
               type = lib.types.str;
-              description = "The trust domain that this agent belongs to";
+              description = "The trust domain that this agent belongs to (should be no more than 255 characters)";
               example = "example.com";
             };
             data_dir = lib.mkOption {
               type = lib.types.str;
               default = "$STATE_DIRECTORY";
-              description = "The directory where the SPIRE agent stores its data";
+              description = "A directory the agent can use for its runtime data";
             };
             server_address = lib.mkOption {
               type = lib.types.str;
-              description = "The address of the SPIRE server";
+              description = "DNS name or IP address of the SPIRE server";
               example = "server.example.com";
             };
             server_port = lib.mkOption {
               type = lib.types.port;
               default = 8081;
-              description = "The port on which the SPIRE server is listening";
+              description = "Port number of the SPIRE server";
             };
             socket_path = lib.mkOption {
               type = lib.types.path;
               default = "/run/spire/agent/public/api.sock";
-              description = "The path to the SPIRE agent socket";
+              description = "Location to bind the SPIRE Agent API socket (Unix only)";
             };
             join_token = lib.mkOption {
               type = lib.types.nullOr lib.types.str;
@@ -121,7 +121,7 @@ in
     expandEnv = lib.mkOption {
       type = lib.types.bool;
       default = true;
-      description = "Expand environment variables in SPIRE config file";
+      description = "Expand environment $VARIABLES in the config file";
     };
 
   };
