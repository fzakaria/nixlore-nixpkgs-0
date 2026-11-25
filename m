From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/phpfpm: more aggressive hardening
Date: Wed, 25 Nov 2026 00:12:24 +0000
Message-ID: <592746.patch.a2ca11bb7f01@nixpkgs.nixlore.dev>
In-Reply-To: <592746@nixpkgs.nixlore.dev>
References: <592746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592746/commits/a2ca11bb7f016b1291167bfd8293bf99e306cab6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PHP had two releases with a bunch of security vulns and that's also
pretty exposed software.

For now it's still `root` that the service runs at[1], so this greatly
reduces the surface already. I'm trying to get things done here that
apply to 99% of all software and thus qualify as default without chasing
regressions.

Two noteworthy things:

* MemoryDenyWriteExecute=yes doesn't seem doable due to PCRE2 use
  (pcre.jit=on) and I could trivially trigger test failures in multiple
  applications because of this. Needs more work if feasible at all.

* SystemCallFilter=@system-service seems a sensible default.
  `~@privileged` broke at least the Nextcloud's mail test:

        nextcloud # [74375.719442] nextcloud phpfpm-nextcloud-pre-start[398]: chown: changing ownership of '/run/phpfpm-nextcloud/credentials/mail_smtppassword': Operation not permitted
        nextcloud # [74375.719686] nextcloud phpfpm-nextcloud-pre-start[398]: chown: changing ownership of '/run/phpfpm-nextcloud/credentials/': Operation not permitted
        nextcloud # [74378.658793] nextcloud systemd[1]: phpfpm-nextcloud.service: Control process exited, code=exited, status=1/FAILURE

[1] Follow-up would be to also look into changing this.

(cherry picked from commit 0c0b4858e136ca6292e1c5ad2ae650abbfe244cd)
---
 nixos/modules/services/web-apps/nextcloud.nix |  8 +++++
 .../services/web-servers/phpfpm/default.nix   | 31 +++++++++++++++++++
 nixos/tests/php/fpm.nix                       |  2 ++
 3 files changed, 41 insertions(+)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index b334dc3e4fab..7b062969b05d 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -1557,6 +1557,14 @@ in
             #        user by copying them somewhere else and overriding CREDENTIALS_DIRECTORY
             #        for php. This is currently necessary as the unit runs as root.
             serviceConfig.RuntimeDirectory = lib.mkForce "phpfpm phpfpm-nextcloud";
+
+            # Needed for the preStart script below.
+            # It's being run as root and phpfpm doesn't have capabilities on its own to override
+            # these checks.
+            # Running this as nextcloud isn't an option either since we need root permissions to
+            # create & chown the 'credentials' dir inside $RUNTIME_DIRECTORY.
+            # Proper fix would be to actually run rootless phpfpm.
+            serviceConfig.CapabilityBoundingSet = [ "CAP_DAC_OVERRIDE" ];
             preStart = ''
               umask 0077
 
diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
index 978859985271..600e91b09b35 100644
--- a/nixos/modules/services/web-servers/phpfpm/default.nix
+++ b/nixos/modules/services/web-servers/phpfpm/default.nix
@@ -395,6 +395,37 @@ in
             RuntimeDirectoryPreserve = true; # Relevant when multiple processes are running
             Restart = "always";
             WatchdogSec = 15;
+            NoNewPrivileges = true;
+            ProcSubset = "pid";
+            ProtectProc = "invisible";
+            PrivateBPF = true;
+            ProtectHostname = true;
+            ProtectClock = true;
+            ProtectKernelTunables = true;
+            ProtectKernelModules = true;
+            ProtectKernelLogs = true;
+            ProtectControlGroups = true;
+            RestrictNamespaces = true;
+            LockPersonality = true;
+            RestrictRealtime = true;
+            RestrictSUIDSGID = true;
+            PrivateMounts = true;
+            RemoveIPC = true;
+            SystemCallFilter = [ "@system-service" ];
+            SystemCallArchitectures = "native";
+            SystemCallErrorNumber = "EPERM";
+            UMask = "0007";
+            MemoryDenyWriteExecute = false; # for pcre2 jit
+            CapabilityBoundingSet = [
+              "CAP_CHOWN"
+              "CAP_KILL"
+              "CAP_SETUID"
+              "CAP_SETGID"
+              "CAP_SETPCAP"
+            ]
+            ++ lib.optionals (poolOpts.settings ? chroot) [
+              "CAP_SYS_CHROOT"
+            ];
           };
       }
     ) cfg.pools;
diff --git a/nixos/tests/php/fpm.nix b/nixos/tests/php/fpm.nix
index 16377ec19c24..30fe6d763fc8 100644
--- a/nixos/tests/php/fpm.nix
+++ b/nixos/tests/php/fpm.nix
@@ -76,5 +76,7 @@
       for ext in ["json", "opcache", "pdo_mysql", "pdo_pgsql", "pdo_sqlite", "apcu"]:
           assert ext in response, f"Missing {ext} extension"
           machine.succeed(f'test -n "$(php -m | grep -i {ext})"')
+
+      machine.log(machine.execute("systemd-analyze security phpfpm-foobar.service | grep -v ✓")[1])
     '';
 }
