From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/redis: use replace-secret for sentinel auth-pass
Date: Sat, 17 Oct 2026 01:21:12 +0000
Message-ID: <575068.patch.aedd822cbb91@nixpkgs.nixlore.dev>
In-Reply-To: <575068@nixpkgs.nixlore.dev>
References: <575068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575068/commits/aedd822cbb919b620d53c902fcc126a18dd0edcd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 84ffc284cc0df4318434cc0496920a82106fd442)
---
 nixos/modules/services/databases/redis.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
index b735ffd79e70..2c27519af140 100644
--- a/nixos/modules/services/databases/redis.nix
+++ b/nixos/modules/services/databases/redis.nix
@@ -647,13 +647,14 @@ in
                   fi
                 ''}
                 ${lib.optionalString (conf.sentinelAuthPassFile != null) ''
-                  sentinel_auth_pass_line="sentinel auth-pass ${conf.sentinelMasterName} $(cat ${lib.escapeShellArg conf.sentinelAuthPassFile})"
+                  sentinel_auth_pass_line="sentinel auth-pass ${conf.sentinelMasterName} @SENTINEL_AUTH_PASS@"
                   if grep -qE "^sentinel auth-pass ${conf.sentinelMasterName}\b" "${redisConfVar}"; then
                     sed -i \
                       "s|^sentinel auth-pass ${conf.sentinelMasterName}\b.*|$sentinel_auth_pass_line|" "${redisConfVar}"
                   else
                     echo "$sentinel_auth_pass_line" >> "${redisConfVar}"
                   fi
+                  ${lib.getExe pkgs.replace-secret} '@SENTINEL_AUTH_PASS@' ${lib.escapeShellArg conf.sentinelAuthPassFile} "${redisConfVar}"
                 ''}
               ''
             );
