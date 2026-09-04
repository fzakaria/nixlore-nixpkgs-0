From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/redis: use replace-secret for requirepass and masterauth
Date: Fri, 04 Sep 2026 10:17:00 +0000
Message-ID: <559849.patch.37a76db915dc@nixpkgs.nixlore.dev>
In-Reply-To: <559849@nixpkgs.nixlore.dev>
References: <559849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559849/commits/37a76db915dc3c8406bb38c34001b512acc19078
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/redis.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
index 543f8fd635f5..79f5a8324bb2 100644
--- a/nixos/modules/services/databases/redis.nix
+++ b/nixos/modules/services/databases/redis.nix
@@ -622,13 +622,15 @@ in
                 fi
                 echo 'include "${redisConfStore}"' > "${redisConfRun}"
                 ${lib.optionalString (conf.requirePassFile != null) ''
-                  echo "requirepass $(cat ${lib.escapeShellArg conf.requirePassFile})" >> "${redisConfRun}"
+                  echo "requirepass @REQUIRE_PASS@" >> "${redisConfRun}"
+                  ${lib.getExe pkgs.replace-secret} '@REQUIRE_PASS@' ${lib.escapeShellArg conf.requirePassFile} "${redisConfRun}"
                 ''}
                 ${lib.optionalString (conf.masterUser != null) ''
                   echo "masteruser ${conf.masterUser}" >> "${redisConfRun}"
                 ''}
                 ${lib.optionalString (conf.masterAuthFile != null) ''
-                  echo "masterauth $(cat ${lib.escapeShellArg conf.masterAuthFile})" >> "${redisConfRun}"
+                  echo "masterauth @MASTER_AUTH@" >> "${redisConfRun}"
+                  ${lib.getExe pkgs.replace-secret} '@MASTER_AUTH@' ${lib.escapeShellArg conf.masterAuthFile} "${redisConfRun}"
                 ''}
                 ${lib.optionalString (conf.sentinelMasterHost != null) ''
                   sentinel_monitor_line="sentinel monitor ${conf.sentinelMasterName} ${conf.sentinelMasterHost} ${toString conf.sentinelMasterPort} ${toString conf.sentinelMasterQuorum}"
