From: "sebastianpetrovski" <hello@sebastianpetrovski.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/litellm: format stateDir warning
Date: Thu, 05 Mar 2026 23:53:14 +0000
Message-ID: <497027.patch.9e16cc0f2073@nixpkgs.nixlore.dev>
In-Reply-To: <497027@nixpkgs.nixlore.dev>
References: <497027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497027/commits/9e16cc0f20738be0abe63010566396c577ac4334
X-GitHub-Login: sebastianpetrovski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/litellm.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/litellm.nix b/nixos/modules/services/misc/litellm.nix
index 116ce884c7a3..539b1c4e32ba 100644
--- a/nixos/modules/services/misc/litellm.nix
+++ b/nixos/modules/services/misc/litellm.nix
@@ -140,8 +140,9 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    warnings = lib.optional (!lib.hasPrefix "/var/lib/" (toString cfg.stateDir))
-      "services.litellm.stateDir is set to '${toString cfg.stateDir}', but the module provisions state under /var/lib via systemd StateDirectory while using DynamicUser. Paths outside /var/lib may not be writable for the service.";
+    warnings =
+      lib.optional (!lib.hasPrefix "/var/lib/" (toString cfg.stateDir))
+        "services.litellm.stateDir is set to '${toString cfg.stateDir}', but the module provisions state under /var/lib via systemd StateDirectory while using DynamicUser. Paths outside /var/lib may not be writable for the service.";
 
     systemd.services.litellm = {
       description = "LLM Gateway to provide model access, fallbacks and spend tracking across 100+ LLMs.";
