From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/27] nixos/kopia/snapshot: replace per-knob systemd options with extraServiceConfig
Date: Fri, 27 Feb 2026 16:46:28 +0000
Message-ID: <494870.patch.ad4b7d2c5657@nixpkgs.nixlore.dev>
In-Reply-To: <494870@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870/commits/ad4b7d2c56575373bf7ca8caf0fcc0f07f2a7760
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drops the `nice` / `ioSchedulingClass` / `ioWeight` named options for an
`attrsOf unitOption` passthrough. Default keeps the background-task
priorities (Nice=19, CPUWeight=10, IOSchedulingClass=idle, IOWeight=10).
---
 .../backup/kopia/snapshot-service.nix         | 46 ++++++-------------
 1 file changed, 15 insertions(+), 31 deletions(-)

diff --git a/nixos/modules/services/backup/kopia/snapshot-service.nix b/nixos/modules/services/backup/kopia/snapshot-service.nix
index ede0405e5623..9e5ab664bdde 100644
--- a/nixos/modules/services/backup/kopia/snapshot-service.nix
+++ b/nixos/modules/services/backup/kopia/snapshot-service.nix
@@ -115,34 +115,20 @@ in
                   '';
                 };
 
-                nice = lib.mkOption {
-                  type = lib.types.ints.between (-20) 19;
-                  default = 19;
-                  description = "Niceness value for the snapshot service. See {manpage}`nice(1)`.";
-                };
-
-                ioSchedulingClass = lib.mkOption {
-                  type = lib.types.enum [
-                    "idle"
-                    "best-effort"
-                    "realtime"
-                    "none"
-                  ];
-                  default = "idle";
-                  description = ''
-                    I/O scheduling class for the snapshot service (see
-                    {manpage}`ionice(1)`). Only effective with the CFQ I/O
-                    scheduler; use {option}`ioWeight` instead on systems with
-                    mq-deadline / bfq / none. Set to `"none"` to leave unset.
-                  '';
-                };
-
-                ioWeight = lib.mkOption {
-                  type = with lib.types; nullOr (ints.between 1 10000);
-                  default = 10;
+                extraServiceConfig = lib.mkOption {
+                  type = lib.types.attrsOf unitOption;
+                  default = {
+                    Nice = 19;
+                    CPUWeight = 10;
+                    IOSchedulingClass = "idle";
+                    IOWeight = 10;
+                  };
                   description = ''
-                    cgroup v2 I/O weight for the snapshot service (1-10000).
-                    Set to `null` to leave unset.
+                    Extra systemd service config merged on top of the module's
+                    hardening defaults. The default value sets background-task
+                    priority via `Nice`, `CPUWeight`, `IOSchedulingClass`, and
+                    `IOWeight`; override individual keys to tune. Any systemd
+                    {manpage}`systemd.exec(5)` directive can be set here.
                   '';
                 };
 
@@ -259,10 +245,8 @@ in
                 "/var/lib/kopia/${backupName}"
               ]
               ++ lib.optional (backup.repository ? filesystem) backup.repository.filesystem.path;
-              Nice = snapshot.nice;
-              IOSchedulingClass = lib.mkIf (snapshot.ioSchedulingClass != "none") snapshot.ioSchedulingClass;
-              IOWeight = lib.mkIf (snapshot.ioWeight != null) snapshot.ioWeight;
-            };
+            }
+            // snapshot.extraServiceConfig;
           };
         }
       ) backup.snapshots
