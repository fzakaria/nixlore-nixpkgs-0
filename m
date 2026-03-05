From: "sebastianpetrovski" <hello@sebastianpetrovski.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/litellm: clarify stateDir constraints with DynamicUser
Date: Thu, 05 Mar 2026 23:53:13 +0000
Message-ID: <497027.patch.4e91fd4d8f2b@nixpkgs.nixlore.dev>
In-Reply-To: <497027@nixpkgs.nixlore.dev>
References: <497027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497027/commits/4e91fd4d8f2b29c3edc36e01dadc7648c451c8a0
X-GitHub-Login: sebastianpetrovski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module provisions state under /var/lib via systemd StateDirectory, so values outside /var/lib are typically not writable for the dynamic user. Add documentation and a warning.
---
 nixos/modules/services/misc/litellm.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/litellm.nix b/nixos/modules/services/misc/litellm.nix
index 63df4eb40fb0..116ce884c7a3 100644
--- a/nixos/modules/services/misc/litellm.nix
+++ b/nixos/modules/services/misc/litellm.nix
@@ -20,7 +20,15 @@ in
         type = types.path;
         default = "/var/lib/litellm";
         example = "/home/foo";
-        description = "State directory of LiteLLM.";
+        description = ''
+          State directory of LiteLLM.
+
+          This module runs with `DynamicUser = true` and provisions state via
+          systemd `StateDirectory=...`, which places state under `/var/lib`.
+          Setting this to a location outside `/var/lib` is therefore generally
+          unsupported unless the module is extended to run as a persistent user
+          and to provision/chown the directory accordingly.
+        '';
       };
 
       host = lib.mkOption {
@@ -132,6 +140,9 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    warnings = lib.optional (!lib.hasPrefix "/var/lib/" (toString cfg.stateDir))
+      "services.litellm.stateDir is set to '${toString cfg.stateDir}', but the module provisions state under /var/lib via systemd StateDirectory while using DynamicUser. Paths outside /var/lib may not be writable for the service.";
+
     systemd.services.litellm = {
       description = "LLM Gateway to provide model access, fallbacks and spend tracking across 100+ LLMs.";
       wantedBy = [ "multi-user.target" ];
