From: "git@71rd.net" <git@71rd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nftables: switch location of rules to be removed to `/run`
Date: Tue, 11 Aug 2026 07:53:12 +0000
Message-ID: <551381.patch.5b2a8ca57322@nixpkgs.nixlore.dev>
In-Reply-To: <551381@nixpkgs.nixlore.dev>
References: <551381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551381/commits/5b2a8ca57322856b9ad7c23bfaedd39660798e54
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change the position of the file containing all nftables rules
that have to be deleted on stop/reload of the current nftables
process from '/var/lib/nftables/deletions.nft` to
`/run/nftables/deletions.nft`.

The list of rules to be deleted is only valid while the service
is running and does not need to be persisted.
In cases where users rollback the content of the `/var/lib`
directory, for example when restoring data from a backup, they
might not notice that they are overwriting the current deletion
rules. This might lead to the directory being out-of-sync with
the state of nftables.

Following the Filesystem Hierarchy Standard, the `/var/lib`
directory is to be used by applications to store state
"between invocations and between different instances of the
same application. State information should generally remain
valid after a reboot."
The `/run` directory is instead intended to store run-time
variable data since boot, that is not intended to be backed up and
is cleared after reboot.
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 ++
 nixos/modules/services/networking/nftables.nix    | 5 +++--
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 4b237e95cb5c..fda2f6bd3cfb 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -494,6 +494,8 @@ The above example can be migrated via the following structured code block:
 
 - `services.xserver.desktopManager.phosh` has been renamed to [`services.desktopManager.phosh`](#opt-services.desktopManager.phosh.enable). The old option path continues to work via a compatibility alias.
 
+- `services.nftables` now stores rules to be deleted on reload in the "nftables" `RuntimeDirectory`. `/var/lib/nftables` is no longer used and `StateDirectory` directive was removed from the unit.
+
 - The `newuidmap` and `newgidmap` security wrappers are now installed with `cap_setuid`/`cap_setgid` file capabilities instead of the setuid-root bit, matching shadow's `--with-fcaps` install mode and other major distributions. Rootless containers (podman, docker-rootless, unprivileged user namespaces) are unaffected. The only behavioural change is that mapping host uid 0 via `/etc/subuid` (which NixOS never configures by default) additionally requires `cap_setfcap`; users who explicitly grant uid 0 in a subuid range can restore the previous behaviour with `security.wrappers.newuidmap.capabilities = lib.mkForce "cap_setuid,cap_setfcap+ep";`.
 
 - The `authelia` module now uses systemd's `LoadCredential` to load all files defined in `secrets`. As such, these files no longer need to be readable by the authelia user and group: they can for example be set to be only readable by the root user.
diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
index 5a6671d1ccf3..6f8cef316360 100644
--- a/nixos/modules/services/networking/nftables.nix
+++ b/nixos/modules/services/networking/nftables.nix
@@ -312,7 +312,7 @@ in
             }
             ${cfg.extraDeletions}
           '';
-          deletionsScriptVar = "/var/lib/nftables/deletions.nft";
+          deletionsScriptVar = "/run/nftables/deletions.nft";
           makeDeletions = "${pkgs.nftables}/bin/nft -f ${deletionsScriptVar}";
           ensureDeletions = pkgs.writeShellScript "nftables-ensure-deletions" ''
             touch ${deletionsScriptVar}
@@ -383,7 +383,8 @@ in
             makeDeletions
             cleanupDeletionsScript
           ];
-          StateDirectory = "nftables";
+          RuntimeDirectory = "nftables";
+          RuntimeDirectoryPreserve = true;
         };
       unitConfig.DefaultDependencies = false;
     };
