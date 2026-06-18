From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/litellm: warn when database mode lacks a prisma client
Date: Thu, 18 Jun 2026 22:55:45 +0000
Message-ID: <533132.patch.3a97e738148d@nixpkgs.nixlore.dev>
In-Reply-To: <533132@nixpkgs.nixlore.dev>
References: <533132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533132/commits/3a97e738148d24f49d12b8c90c14c81e5bb43132
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 nixos/modules/services/misc/litellm.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/nixos/modules/services/misc/litellm.nix b/nixos/modules/services/misc/litellm.nix
index c23b99e5ef71..3cd1702be6f2 100644
--- a/nixos/modules/services/misc/litellm.nix
+++ b/nixos/modules/services/misc/litellm.nix
@@ -162,6 +162,19 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    warnings =
+      lib.optional
+        (
+          cfg.package == pkgs.litellm
+          && ((cfg.settings.general_settings.database_url or null) != null || cfg.environment ? DATABASE_URL)
+        )
+        ''
+          services.litellm is configured with a database, but the litellm package in Nixpkgs
+          does not include a Prisma client generated against its schema, so the proxy will not
+          start (https://github.com/NixOS/nixpkgs/issues/432925). Override
+          services.litellm.package with a build that generates one.
+        '';
+
     systemd.tmpfiles.rules = [
       "d '${cfg.stateDir}/ui' 0700 - - - -"
       "d '${cfg.stateDir}/tiktoken-cache' 0700 - - - -"
