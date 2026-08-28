From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/btrfs: Add ConditionPathExists to autoscrub
Date: Fri, 28 Aug 2026 07:41:49 +0000
Message-ID: <557282.patch.1b1a5538d6b4@nixpkgs.nixlore.dev>
In-Reply-To: <557282@nixpkgs.nixlore.dev>
References: <557282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557282/commits/1b1a5538d6b4881adb053b7c2c1c53867bb4dd7d
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds a ConditionPathExists for the respective file system to
the btrfs autoscrubbing service, as performing the respective command
without the respective path (either an actual path or block device file)
is not possible.

Personally speaking, I would like to add a bindsTo dependency to the
respective device file, but the argument does not necessarily have to be
a block device, so doing so is not really possible.

Conversely, we can also not use RequiresMountFor because the parameter
might be a block device, which is not a mount point either.
---
 nixos/modules/tasks/filesystems/btrfs.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
index e3f3fe29e3ae..d55125c2de4f 100644
--- a/nixos/modules/tasks/filesystems/btrfs.nix
+++ b/nixos/modules/tasks/filesystems/btrfs.nix
@@ -206,6 +206,10 @@ in
                   (${pkgs.btrfs-progs}/bin/btrfs scrub status ${fs} | ${pkgs.gnugrep}/bin/grep finished) || ${pkgs.btrfs-progs}/bin/btrfs scrub cancel ${fs}
                 '';
               };
+
+              unitConfig = {
+                ConditionPathExists = "${fs}";
+              };
             };
         in
         listToAttrs (map scrubService cfgScrub.fileSystems);
