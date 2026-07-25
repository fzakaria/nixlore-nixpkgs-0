From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/bird: Use run0 instead of sudo for the wrapper
Date: Sat, 25 Jul 2026 14:04:20 +0000
Message-ID: <545617.patch.23710c42d21e@nixpkgs.nixlore.dev>
In-Reply-To: <545617@nixpkgs.nixlore.dev>
References: <545617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545617/commits/23710c42d21e952cf0589e8bd4eb6964707a34a5
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit replaces all occurrences of sudo by run0 for the wrapper.
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 +-
 nixos/modules/services/networking/bird.nix        | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index cea234c9f8bb..a6d36d580725 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -136,7 +136,7 @@
 
 - `security.run0.enableSudoAlias` now uses the `run0-sudo-shim` instead of a shell-script to improve compatibility.
 
-- Added `services.bird.installWrapper` which puts `birdc` behind a `sudo(8)` wrapper.
+- Added `services.bird.installWrapper` which puts `birdc` behind a `run0(8)` wrapper.
 
 - With `system.etc.overlay.mutable = false`, NixOS now ships an empty `/etc/machine-id` in the image. Previously the file was absent and systemd logged `System cannot boot: Missing /etc/machine-id and /etc/ is read-only` while `ConditionFirstBoot` fired on every boot. With this change, systemd now overlays a transient ID from `/run/machine-id` for the session, and `systemd-machine-id-commit.service` has `ConditionFirstBoot` so it writes the machine-id through to a persistent backing file when one is bind-mounted over `/etc/machine-id`. To persist the machine-id across reboots, bind-mount a writable file containing `uninitialized` over `/etc/machine-id` from the initrd, or set `systemd.machine_id=` on the kernel command line (use `systemd.machine_id=firmware` to derive a stable ID on hardware that supports it).
 
diff --git a/nixos/modules/services/networking/bird.nix b/nixos/modules/services/networking/bird.nix
index e12bf4cc74f3..b31cb15ddfa2 100644
--- a/nixos/modules/services/networking/bird.nix
+++ b/nixos/modules/services/networking/bird.nix
@@ -24,7 +24,7 @@ let
   userWrapper = pkgs.writeShellApplication {
     name = "birdc";
     text = ''
-      exec sudo -u bird \
+      exec ${pkgs.systemd}/bin/run0 -u bird \
         "${lib.getExe' cfg.package "birdc"}" \
         "$@"
     '';
@@ -78,12 +78,12 @@ in
         type = types.bool;
         default = false;
         description = ''
-          Whether to install a sudo(8) wrapper around `birdc`, ensuring that the
+          Whether to install a run0(8) wrapper around `birdc`, ensuring that the
           command is executed as the `bird` user and not (accidentially) as
           root.
 
           An alternative would be to add the respective users to the bird group
-          manually instead of using sudo(8), which may or may not be preferred
+          manually instead of using run0(8), which may or may not be preferred
           depending on the use case.
         '';
       };
