From: "ostermayer" <ostermayer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/duplicity: use the backup action so the first backup works
Date: Sat, 21 Nov 2026 13:47:02 +0000
Message-ID: <591319.patch.c17ffd9ed49f@nixpkgs.nixlore.dev>
In-Reply-To: <591319@nixpkgs.nixlore.dev>
References: <591319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591319/commits/c17ffd9ed49f632cee83537af38dd6ae21ee8c97
X-GitHub-Login: ostermayer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/backup/duplicity.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/duplicity.nix b/nixos/modules/services/backup/duplicity.nix
index 9fce2e66d8a4..9c5a6b664362 100644
--- a/nixos/modules/services/backup/duplicity.nix
+++ b/nixos/modules/services/backup/duplicity.nix
@@ -191,7 +191,7 @@ in
             ${lib.optionalString (
               cfg.cleanup.maxIncr != null
             ) "${dup} remove-all-inc-of-but-n-full ${toString cfg.cleanup.maxIncr} ${target} --force ${extra}"}
-            exec ${dup} ${if cfg.fullIfOlderThan == "always" then "full" else "incr"} ${
+            exec ${dup} ${if cfg.fullIfOlderThan == "always" then "full" else "backup"} ${
               lib.escapeShellArgs (
                 [
                   cfg.root
