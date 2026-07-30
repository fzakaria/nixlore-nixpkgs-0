From: "Alexey Lebedeff" <binarin@binarin.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forgejo module: regenerate authorized_principals on startup
Date: Thu, 30 Jul 2026 18:32:57 +0000
Message-ID: <547487.patch.1d8eea885d71@nixpkgs.nixlore.dev>
In-Reply-To: <547487@nixpkgs.nixlore.dev>
References: <547487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547487/commits/1d8eea885d71499ac66649fff2ed17e142bdf43f
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

previously only authorized_keys were handled by nixos module.

there are no API endpoints exposed by forgejo to do the same for
authorized_principals, but there is a pair of internal cronjobs that
achieves the same result.
---
 nixos/modules/services/misc/forgejo.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
index 6834ca2008ea..945b025bf40d 100644
--- a/nixos/modules/services/misc/forgejo.nix
+++ b/nixos/modules/services/misc/forgejo.nix
@@ -560,6 +560,17 @@ in
       lfs = mkIf cfg.lfs.enable {
         PATH = cfg.lfs.contentDir;
       };
+
+      # there is no `forgejo admin regenerate principals` to
+      # regenerate `authorized_principals`, but there is an internal
+      # cronjob that does the same. The downside of having it here is
+      # that installations made with `useWizard = true` and using SSH
+      # certificates at the same will still be affected by stale
+      # paths.
+      "cron.resync_all_sshprincipals" = {
+        ENABLED = mkDefault true;
+        RUN_AT_START = mkDefault true;
+      };
     };
 
     services.forgejo.secrets = {
