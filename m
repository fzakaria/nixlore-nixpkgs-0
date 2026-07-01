From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/btrfs: escape paths for scrubbing
Date: Wed, 01 Jul 2026 20:59:42 +0000
Message-ID: <537569.patch.0ea9e055a711@nixpkgs.nixlore.dev>
In-Reply-To: <537569@nixpkgs.nixlore.dev>
References: <537569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537569/commits/0ea9e055a711ee00e01050bd43b588179ab7958c
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Escape the paths to the btrfs mount points used in systemd units for
scrubbing the filesystem.  This means mount points that contain spaces
or other characters that need escaping can still be used.
---
 nixos/modules/tasks/filesystems/btrfs.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
index 1cff79f887b6..87ce00cb9e78 100644
--- a/nixos/modules/tasks/filesystems/btrfs.nix
+++ b/nixos/modules/tasks/filesystems/btrfs.nix
@@ -196,10 +196,11 @@ in
                 IOSchedulingClass = "idle";
                 ExecStart = "${pkgs.btrfs-progs}/bin/btrfs scrub start -B ${
                   lib.optionalString (cfgScrub.limit != null) "--limit ${cfgScrub.limit}"
-                } ${fs}";
+                } ${utils.escapeSystemdExecArg fs}";
                 # if the service is stopped before scrub end, cancel it
                 ExecStop = pkgs.writeShellScript "btrfs-scrub-maybe-cancel" ''
-                  (${pkgs.btrfs-progs}/bin/btrfs scrub status ${fs} | ${pkgs.gnugrep}/bin/grep finished) || ${pkgs.btrfs-progs}/bin/btrfs scrub cancel ${fs}
+                  fs=${lib.escapeShellArg fs}
+                  (${pkgs.btrfs-progs}/bin/btrfs scrub status "$fs" | ${pkgs.gnugrep}/bin/grep finished) || ${pkgs.btrfs-progs}/bin/btrfs scrub cancel "$fs"
                 '';
               };
             };
