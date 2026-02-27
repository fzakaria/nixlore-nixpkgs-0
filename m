From: "mood" <mood.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/27] nixos/kopia: require known hosts for SFTP
Date: Fri, 27 Feb 2026 16:46:39 +0000
Message-ID: <494870.patch.b5f080876918@nixpkgs.nixlore.dev>
In-Reply-To: <494870@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870/commits/b5f08087691804f8d6890fc029bfd6c08cd79633
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/backup/kopia/repository-service.nix  | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/backup/kopia/repository-service.nix b/nixos/modules/services/backup/kopia/repository-service.nix
index 6db36e774a0b..ad80b90f3db0 100644
--- a/nixos/modules/services/backup/kopia/repository-service.nix
+++ b/nixos/modules/services/backup/kopia/repository-service.nix
@@ -187,11 +187,12 @@ let
       };
 
       knownHostsFile = lib.mkOption {
-        type = with lib.types; nullOr str;
-        default = null;
+        type = lib.types.str;
         description = ''
-          Path to SSH known_hosts file for host key verification.
+          Path to SSH known_hosts file for host key verification. Kopia requires
+          this when connecting to an SFTP repository.
         '';
+        example = "/etc/ssh/ssh_known_hosts";
       };
     };
   };
@@ -457,9 +458,7 @@ in
                 ${lib.optionalString (sftp.keyFile != null) ''
                   REPO_ARGS="$REPO_ARGS --keyfile ${lib.escapeShellArg sftp.keyFile}"
                 ''}
-                ${lib.optionalString (sftp.knownHostsFile != null) ''
-                  REPO_ARGS="$REPO_ARGS --known-hosts ${lib.escapeShellArg sftp.knownHostsFile}"
-                ''}
+                REPO_ARGS="$REPO_ARGS --known-hosts ${lib.escapeShellArg sftp.knownHostsFile}"
                 # TODO: waiting upstream fix(https://github.com/kopia/kopia/issues/5180)
                 ${lib.optionalString (sftp.passwordFile != null) ''
                   REPO_ARGS="$REPO_ARGS --sftp-password $(cat ${lib.escapeShellArg sftp.passwordFile})"
@@ -512,7 +511,9 @@ in
           restartIfChanged = false;
           wants = lib.mkIf needsNetwork [ "network-online.target" ];
           after = lib.mkIf needsNetwork [ "network-online.target" ];
-          unitConfig.RequiresMountsFor = lib.optional (backup.repository ? filesystem) backup.repository.filesystem.path;
+          unitConfig.RequiresMountsFor = lib.optional (
+            backup.repository ? filesystem
+          ) backup.repository.filesystem.path;
           environment = {
             KOPIA_CONFIG_PATH = "/var/lib/kopia/${name}/repository.config";
             KOPIA_CACHE_DIRECTORY = "/var/cache/kopia/${name}";
