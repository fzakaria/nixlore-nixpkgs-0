From: "Justin Bassett" <jbassett@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/borgbackup: allow long-running backups
Date: Wed, 22 Jul 2026 01:11:28 +0000
Message-ID: <544398.patch.2005019f6bc7@nixpkgs.nixlore.dev>
In-Reply-To: <544398@nixpkgs.nixlore.dev>
References: <544398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544398/commits/2005019f6bc7c61a3103e7467abda2128af894c4
X-GitHub-Login: Quincunx271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default systemd service type has a max time limit of a minute. We
should use the oneshot type.
---
 nixos/modules/services/backup/borgbackup.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index 59581daeb721..a2de75551eca 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -166,6 +166,8 @@ let
       serviceConfig = {
         User = cfg.user;
         Group = cfg.group;
+        # Allow the job to run as long as it needs to.
+        Type = "oneshot";
         # Only run when no other process is using CPU or disk
         CPUSchedulingPolicy = "idle";
         IOSchedulingClass = "idle";
