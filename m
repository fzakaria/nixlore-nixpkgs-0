From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <niklas@benaco.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/ceph: stop RGW, MDS and MGR before local OSDs and mons
Date: Sat, 31 Oct 2026 13:39:49 +0000
Message-ID: <581408.patch.9047fc582e01@nixpkgs.nixlore.dev>
In-Reply-To: <581408@nixpkgs.nixlore.dev>
References: <581408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581408/commits/9047fc582e0182d2a05b66e10c0b6b2ea6ab6955
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Order the RGW, MDS and MGR services after `ceph-mon.target` and
`ceph-osd.target`, so that systemd stops them before the OSDs and mons
on the same host, e.g. on `systemctl stop ceph.target` or at shutdown.

As explained in the comments, this speeds up shutdown of these services
because daemons that write data as part of their shutdown don't block;
on a loaded system, it could block until systemd kills them.

That was found while debugging ceph NixOS VM test flakyness,
where `nixosTests.ceph-single-node-bluestore` failed at
`ceph dashboard set-rgw-credentials` (the restarted `radosgw` had not
registered with the mgr yet).
The reordering solves that flakyness.
I measured that `radosgw` stopped within 3.3 s in 30 of 30 restarts,
while before this change I saw blocking `radosgw`'s take 11-15 s
additional shutdown time in 7 of 30 restarts, and on a loaded machine
saw the mentioned systemd kill.

Comparison to upstream systemd units:
They order the ceph-osd, ceph-radosgw, ceph-mds and ceph-mgr targets after
ceph-mon.target, which this commit now does for RGW, MDS and MGR, too.
They do not order anything after ceph-osd.target, so they have the same
concurrent-stop problem when RGW, MDS or MGR run on a host with OSDs;
our ordering after ceph-osd.target goes beyond upstream.

Assisted-By: Claude Opus 5.5 in Zoo Code, human review
---
 .../services/network-filesystems/ceph.nix     | 20 ++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/ceph.nix b/nixos/modules/services/network-filesystems/ceph.nix
index 328b33ee7d70..288383d6b229 100644
--- a/nixos/modules/services/network-filesystems/ceph.nix
+++ b/nixos/modules/services/network-filesystems/ceph.nix
@@ -27,6 +27,12 @@ let
       stateDirectory = "ceph/${
         if daemonType == "rgw" then "radosgw" else daemonType
       }/${clusterName}-${daemonId}";
+      isRadosClientDaemon = lib.elem daemonType [
+        "rgw"
+        "mds"
+        "mgr"
+        # There are others but they are currently not provided by this module.
+      ];
     in
     {
       enable = true;
@@ -37,7 +43,19 @@ let
         "network-online.target"
         "time-sync.target"
       ]
-      ++ lib.optional (daemonType == "osd") "ceph-mon.target";
+      ++ lib.optional (daemonType == "osd") "ceph-mon.target"
+      # RGW, MDS and MGR are RADOS clients that do I/O to OSDs when shutting down;
+      # for example, `radosgw` joins its object expirer thread, which may be waiting
+      # in a synchronous RADOS operation (which has no timeout by default).
+      # If the OSDs on the same host are stopped concurrently (e.g. by `systemctl stop ceph.target`
+      # or at system shutdown), that operation, and thus the daemon's shutdown,
+      # can hang until systemd's `TimeoutStopSec` kills the daemon.
+      # Ordering them after the local OSDs and mons fixes that.
+      # On hosts without local OSDs or mons, these orderings have no effect.
+      ++ lib.optionals isRadosClientDaemon [
+        "ceph-mon.target"
+        "ceph-osd.target"
+      ];
       wants = [
         "network-online.target"
         "time-sync.target"
