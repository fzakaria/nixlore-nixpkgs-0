From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/send: change type of passwordFile to str
Date: Wed, 19 Nov 2025 15:34:36 +0000
Message-ID: <463212.patch.cff9d2df63ae@nixpkgs.nixlore.dev>
In-Reply-To: <463212@nixpkgs.nixlore.dev>
References: <463212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463212/commits/cff9d2df63aef86e3c5db03771e76c7b85b8f26e
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/send.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/send.nix b/nixos/modules/services/web-servers/send.nix
index a80cd15644f6..2e58c6cc17cb 100644
--- a/nixos/modules/services/web-servers/send.nix
+++ b/nixos/modules/services/web-servers/send.nix
@@ -116,7 +116,7 @@ in
           default = null;
           example = "/run/agenix/send-redis-password";
           description = ''
-            The path to the file containing the Redis password.
+            The full path to the file containing the Redis password.
 
             If {option}`services.send.redis.createLocally` is set to true,
             the content of this file will be used as the password for the locally created Redis instance.
@@ -158,7 +158,7 @@ in
         ReadWritePaths = cfg.dataDir;
         LoadCredential = lib.optionalString (
           cfg.redis.passwordFile != null
-        ) "redis-password:${cfg.redis.passwordFile}";
+        ) "redis-password:${toString cfg.redis.passwordFile}"; # Avoid path being included in the store
 
         # Hardening
         RestrictAddressFamilies = [
