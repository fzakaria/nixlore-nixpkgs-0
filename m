From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zfs: don't restart import units on switch
Date: Sat, 05 Dec 2026 23:57:52 +0000
Message-ID: <598137.patch.7b78b7a8a683@nixpkgs.nixlore.dev>
In-Reply-To: <598137@nixpkgs.nixlore.dev>
References: <598137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598137/commits/7b78b7a8a68398fca568597ebd271dcd8e730d7f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hosting my `/home` on ZFS has been a painful experience, since ZFS
upgrades would trigger a stop and start of the `zfs-import-home` unit.
That one has no definition for `ExecStop`, but it is `Required`/`After`
by `home.mount` backing my `/home`. Stopping the `zfs-import-home.unit`
tears that down and takes user session scope with me, which kills my
running desktop session.
---
 nixos/modules/tasks/filesystems/zfs.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 503606bb232a..60408e81fe47 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -175,6 +175,10 @@ let
         "zfs-import.target"
       ];
       conflicts = [ "shutdown.target" ];
+      # restarting has no effect, but tears down .mount units needlessly, which
+      # can propagate into .scope units which subsequently logs out users and
+      # disrupts desktop session
+      restartIfChanged = false;
       unitConfig = {
         DefaultDependencies = "no";
       };
