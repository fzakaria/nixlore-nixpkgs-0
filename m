From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/acme: use systemd slices for order-renew concurrency limitation
Date: Tue, 08 Dec 2026 21:39:38 +0000
Message-ID: <599581.patch.0ffd9943c278@nixpkgs.nixlore.dev>
In-Reply-To: <599581@nixpkgs.nixlore.dev>
References: <599581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599581/commits/0ffd9943c278ef72bfba19fddaf1909e785b6c89
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This provides a simpler verison than the current locking mechanism.
To quote the systemd man page

> ConcurrencySoftMax=
> Configures a [...] soft limit on the maximum number of units assigned
> to this slice [...] that may be active at the same time
> If the soft limit is reached any further requested activation of units
> will be queued, but no immediate error is generated. The queued
> activation job will remain queued until the number of concurrent active
> units within the slice is below the limit again.

This does exactly do what we want.
---
 nixos/modules/security/acme/default.nix | 47 +++++--------------------
 nixos/tests/acme/http01-builtin.nix     | 16 ++++-----
 2 files changed, 16 insertions(+), 47 deletions(-)

diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index 4a868b325bde..48c6fe79b45d 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -39,37 +39,6 @@ let
 
   isDomainName = name: !isIP name;
 
-  # Lockdir is acme-setup.service's RuntimeDirectory.
-  # Since that service is a oneshot with RemainAfterExit,
-  # the folder will exist during all renewal services.
-  lockdir = "/run/acme/";
-
-  wrapInFlock =
-    script:
-    # explainer: https://stackoverflow.com/a/60896531
-    ''
-      maxConcurrentRenewals=${toString cfg.maxConcurrentRenewals}
-
-      acquireLock() {
-        echo "Waiting to acquire lock in ${lockdir}"
-        while true; do
-          for i in $(seq 1 $maxConcurrentRenewals); do
-            exec {LOCKFD}> "${lockdir}/$i.lock"
-            if ${pkgs.flock}/bin/flock -n ''${LOCKFD}; then
-              return 0
-            fi
-            exec {LOCKFD}>&-
-          done
-          sleep 1;
-        done
-      }
-
-      if [ "$maxConcurrentRenewals" -gt "0" ]; then
-        acquireLock
-      fi
-    ''
-    + script;
-
   # We need to collect all the ACME webroots to grant them write
   # access in the systemd service.
   webroots = lib.remove null (
@@ -99,7 +68,6 @@ let
     ProtectSystem = "strict";
     ReadWritePaths = [
       "/var/lib/acme"
-      lockdir
     ]
     # Prevent runtime breakage by only adding non-overlapping paths.
     ++ (lib.filter (x: !(lib.strings.hasPrefix "/var/lib/acme/" x)) webroots);
@@ -201,11 +169,6 @@ let
       BindPaths = "/var/lib/acme/.minica:/tmp/ca";
       StateDirectoryMode = "0755";
 
-      # Creates ${lockdir}. Earlier RemainAfterExit=true means
-      # it does not get deleted immediately.
-      RuntimeDirectory = "acme";
-      RuntimeDirectoryMode = "0700";
-
       # Generally, we don't write anything that should be group accessible.
       # Group varies for most ACME units, and setup files are only used
       # under the acme user.
@@ -402,6 +365,7 @@ let
         };
 
         serviceConfig = commonServiceConfig // {
+          Slice = "system-acme-certs.slice";
           Group = data.group;
           UMask = "0027";
 
@@ -418,7 +382,7 @@ let
         # Working directory will be /tmp
         # minica will output to a folder sharing the name of the first domain
         # in the list, which will be ${data.domain}
-        script = wrapInFlock ''
+        script = ''
           set -ex
 
           # Regenerate self-signed certificates (in case the SANs change) until we
@@ -489,6 +453,7 @@ let
         serviceConfig =
           commonServiceConfig
           // {
+            Slice = "system-acme-certs.slice";
             Group = data.group;
 
             RestartSec = data.renewIntervalFailed;
@@ -541,7 +506,7 @@ let
               };
 
         # Working directory will be /tmp
-        script = wrapInFlock ''
+        script = ''
           ${lib.optionalString data.enableDebugLogs "set -x"}
           set -euo pipefail
 
@@ -1366,6 +1331,10 @@ in
         cert: conf: lib.nameValuePair "acme-renew-${cert}" conf.renewTimer
       ) certConfigs;
 
+      systemd.slices."system-acme-certs".sliceConfig = {
+        ConcurrencySoftMax = cfg.maxConcurrentRenewals;
+      };
+
       systemd.tmpfiles.settings."10-acme" =
         lib.genAttrs
           (lib.concatMap (dir: [
diff --git a/nixos/tests/acme/http01-builtin.nix b/nixos/tests/acme/http01-builtin.nix
index bc7a72acbe44..30bda5c068dc 100644
--- a/nixos/tests/acme/http01-builtin.nix
+++ b/nixos/tests/acme/http01-builtin.nix
@@ -15,12 +15,12 @@ let
   });
   migrationTestLego = pkgs.writeShellScriptBin "lego" ''
     if [[ ''${1-} == migrate ]]; then
-      printf '1\n' >> /run/acme/test-migration-attempts
-      if ! mkdir /run/acme/test-migration-active; then
-        touch /run/acme/test-migration-collision
+      printf '1\n' >> /var/lib/acme/test-migration-attempts
+      if ! mkdir /var/lib/acme/test-migration-active; then
+        touch /var/lib/acme/test-migration-collision
         exit 99
       fi
-      trap 'rm -rf /run/acme/test-migration-active' EXIT
+      trap 'rm -rf /var/lib/acme/test-migration-active' EXIT
       sleep 2
     fi
 
@@ -286,14 +286,14 @@ in
               chown -R acme:acme /var/lib/acme/.lego/accounts "/var/lib/acme/.lego/{cert}"
               chmod -R u=rwX,g=,o= /var/lib/acme/.lego/accounts
               chmod -R u=rwX,g=rX,o= "/var/lib/acme/.lego/{cert}"
-              rm -rf /run/acme/test-migration-*
+              rm -rf /var/lib/acme/test-migration-*
               """
           )
 
           builtin.succeed(f"systemctl start {' '.join(migration_units)}")
-          builtin.succeed('test "$(wc -l < /run/acme/test-migration-attempts)" -eq 1')
-          builtin.succeed("test ! -e /run/acme/test-migration-active")
-          builtin.succeed("test ! -e /run/acme/test-migration-collision")
+          builtin.succeed('test "$(wc -l < /var/lib/acme/test-migration-attempts)" -eq 1')
+          builtin.succeed("test ! -e /var/lib/acme/test-migration-active")
+          builtin.succeed("test ! -e /var/lib/acme/test-migration-collision")
           builtin.succeed(
               f"""
               set -euo pipefail
