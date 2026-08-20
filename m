From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: 20.2.3 -> 20.2.4
Date: Thu, 20 Aug 2026 15:49:28 +0000
Message-ID: <554686.c5358322188@nixpkgs.nixlore.dev>
In-Reply-To: <554686@nixpkgs.nixlore.dev>
References: <554686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554686#issuecomment-5358322188
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package built for me but I got this VM test failure:
```
monA # [   88.570508] ceph-mon[756]: 2026-08-20T12:52:59.875+0000 7af796dd96c0 -1 log_channel(cluster) log [ERR] : Health check failed: 1 auth service entities with insecure key types (AUTH_INSECURE_SERVICE_KEY_TYPE)
monA # [   90.746638] ceph-mgr[960]: 2026-08-20T12:52:59.088+0000 7b7f7cb71900 -1 mgr[py] Loading module insights in main interpreter
monA # [   93.603336] ceph-mgr[960]: 2026-08-20T12:52:59.541+0000 72e9afa43900 -1 mgr[py] Loading module stats in main interpreter
monA: (finished: must succeed: echo '{"cephx_secret": "AQBCEJNa3s8nHRAANvdsr93KqzBznuIWm2gOGg=="}' | ceph osd new 55ba2294-3e24-478f-bee0-9dca4c231dd9 -i -, in 0.39 seconds)
monA: must succeed: echo '{"cephx_secret": "AQBEEJNac00kExAAXEgy943BGyOpVH1LLlHafQ=="}' | ceph osd new 5e97a838-85b6-43b0-8950-cb56d554d1e5 -i -
monA # [   93.628841] ceph-mgr[960]: 2026-08-20T12:52:59.568+0000 72e9afa43900 -1 mgr[py] Loading module rook in main interpreter
monA # [   87.654518] ceph-mgr[953]: 2026-08-20T12:52:58.396+0000 70cdc6049900 -1 mgr[py] Loading module stats in main interpreter
monA # [   87.688273] ceph-mgr[953]: 2026-08-20T12:52:58.429+0000 70cdc6049900 -1 mgr[py] Loading module rook in main interpreter
monA # [   93.793781] ceph-mgr[960]: 2026-08-20T12:52:59.733+0000 72e9afa43900 -1 mgr[py] Loading module insights in main interpreter
monA # [   87.882674] ceph-mgr[953]: 2026-08-20T12:52:58.623+0000 70cdc6049900 -1 mgr[py] Loading module insights in main interpreter
monA: (finished: must succeed: echo '{"cephx_secret": "AQBEEJNac00kExAAXEgy943BGyOpVH1LLlHafQ=="}' | ceph osd new 5e97a838-85b6-43b0-8950-cb56d554d1e5 -i -, in 0.39 seconds)
monA: must succeed: echo '{"cephx_secret": "AQAdyhZeIaUlARAAGRoidDAmS6Vkp546UFEf5w=="}' | ceph osd new ea999274-13d0-4dd5-9af9-ad25a324f72f -i -
monA: (finished: waiting for success: ceph -s | grep 'mgr: a(active,', in 8.47 seconds)
monA: must succeed: mkfs.xfs /dev/vdb
monA: (finished: must succeed: mkfs.xfs /dev/vdb, in 0.05 seconds)
monA: must succeed: mkfs.xfs /dev/vdc
monA: (finished: must succeed: mkfs.xfs /dev/vdc, in 0.05 seconds)
monA: must succeed: mkfs.xfs /dev/vdd
monA: (finished: must succeed: mkfs.xfs /dev/vdd, in 0.05 seconds)
monA: must succeed: mkdir -p /var/lib/ceph/osd/ceph-0
monA: (finished: must succeed: mkdir -p /var/lib/ceph/osd/ceph-0, in 0.03 seconds)
monA: must succeed: mount /dev/vdb /var/lib/ceph/osd/ceph-0
monA: (finished: must succeed: echo '{"cephx_secret": "AQAdyhZeIaUlARAAGRoidDAmS6Vkp546UFEf5w=="}' | ceph osd new ea999274-13d0-4dd5-9af9-ad25a324f72f -i -, in 0.48 seconds)
monA: must succeed: ceph-osd -i 0 --mkfs --osd-uuid 55ba2294-3e24-478f-bee0-9dca4c231dd9
monA # [   91.224914] XFS (vdb): Mounting V5 Filesystem 70970274-c427-474e-a949-866de497ba37
monA # [   91.230211] XFS (vdb): Ending clean mount
monA: (finished: must succeed: mount /dev/vdb /var/lib/ceph/osd/ceph-0, in 0.03 seconds)
monA: must succeed: mkdir -p /var/lib/ceph/osd/ceph-1
monA: (finished: must succeed: mkdir -p /var/lib/ceph/osd/ceph-1, in 0.02 seconds)
monA: must succeed: mount /dev/vdc /var/lib/ceph/osd/ceph-1
monA # [   91.268802] XFS (vdc): Mounting V5 Filesystem 586339c1-0a8e-4ed5-90ef-20ae3829ece3
monA # [   91.273730] XFS (vdc): Ending clean mount
monA: (finished: must succeed: mount /dev/vdc /var/lib/ceph/osd/ceph-1, in 0.02 seconds)
monA: must succeed: mkdir -p /var/lib/ceph/osd/ceph-2
monA: (finished: must succeed: mkdir -p /var/lib/ceph/osd/ceph-2, in 0.02 seconds)
monA: must succeed: mount /dev/vdd /var/lib/ceph/osd/ceph-2
monA # [   91.310311] XFS (vdd): Mounting V5 Filesystem 3fbcc69c-2d67-486e-8ba6-9ae8b38feb3a
monA # [   91.315785] XFS (vdd): Ending clean mount
monA: (finished: must succeed: mount /dev/vdd /var/lib/ceph/osd/ceph-2, in 0.02 seconds)
monA: must succeed: ceph-authtool --create-keyring /var/lib/ceph/osd/ceph-0/keyring --name osd.0 --add-key AQBCEJNa3s8nHRAANvdsr93KqzBznuIWm2gOGg==
monA # 2026-08-20T12:53:00.890+0000 7e3af09fb6c0 -1 monclient(hunting): handle_auth_bad_method failed to auth with my available methods: (13) Permission denied
monA # failed to fetch mon config (--no-mon-config to skip)
monA: output: 
!!! Traceback (most recent call last):
!!!   File "<string>", line 54, in <module>
!!!     monA.succeed(
!!! 
!!! RequestedAssertionFailed: command `ceph-osd -i 0 --mkfs --osd-uuid 55ba2294-3e24-478f-bee0-9dca4c231dd9` failed (exit code 1)
cleanup
kill QemuMachine (pid 46)
monA # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14)
monA: (finished: must succeed: ceph-authtool --create-keyring /var/lib/ceph/osd/ceph-0/keyring --name osd.0 --add-key AQBCEJNa3s8nHRAANvdsr93KqzBznuIWm2gOGg==, in 0.04 seconds)
monA: must succeed: ceph-authtool --create-keyring /var/lib/ceph/osd/ceph-1/keyring --name osd.1 --add-key AQBEEJNac00kExAAXEgy943BGyOpVH1LLlHafQ==
monA: (finished: must succeed: ceph-authtool --create-keyring /var/lib/ceph/osd/ceph-1/keyring --name osd.1 --add-key AQBEEJNac00kExAAXEgy943BGyOpVH1LLlHafQ==, in 0.04 seconds)
monA: must succeed: ceph-authtool --create-keyring /var/lib/ceph/osd/ceph-2/keyring --name osd.2 --add-key AQAdyhZeIaUlARAAGRoidDAmS6Vkp546UFEf5w==
monA: (finished: must succeed: ceph-authtool --create-keyring /var/lib/ceph/osd/ceph-2/keyring --name osd.2 --add-key AQAdyhZeIaUlARAAGRoidDAmS6Vkp546UFEf5w==, in 0.04 seconds)
monA: must succeed: echo '{"cephx_secret": "AQBCEJNa3s8nHRAANvdsr93KqzBznuIWm2gOGg=="}' | ceph osd new 55ba2294-3e24-478f-bee0-9dca4c231dd9 -i -
(finished: cleanup, in 0.18 seconds)
error: Cannot build '/nix/store/yhdwzilw8l11hqdp98kdy9kb5dbid4a4-vm-test-run-basic-single-node-ceph-cluster-bluestore.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/f9mhj2jv123j3if5xm4fidsiaj603kpm-vm-test-run-basic-single-node-ceph-cluster-bluestore
error: build of '/nix/store/986j25dqaw5m93c6n4dmsg4zw2lxgv1h-vm-test-run-basic-multi-node-ceph-cluster-deprecated-filestore.drv', '/nix/store/bp16y1vbc8xgp6z9lawfdi5ydh78dc24-vm-test-run-basic-multi-node-ceph-cluster-bluestore-cephfs.drv', '/nix/store/g67qw3vad8pizvgh3giynrh480bizjy1-vm-test-run-basic-multi-node-ceph-cluster-bluestore.drv', '/nix/store/mpp9nc8nlmzcp0p2jhhd27iyqywkrhsz-vm-test-run-basic-single-node-ceph-cluster-bluestore-dmcrypt.drv', '/nix/store/yhdwzilw8l11hqdp98kdy9kb5dbid4a4-vm-test-run-basic-single-node-ceph-cluster-bluestore.drv', '/nix/store/zr4b8jdrzpa2j5yamkhvspdziznkzns6-vm-test-run-basic-single-node-ceph-cluster-deprecated-filestore.drv' failed
```
`monA # [   88.570508] ceph-mon[756]: 2026-08-20T12:52:59.875+0000 7af796dd96c0 -1 log_channel(cluster) log [ERR] : Health check failed: 1 auth service entities with insecure key types (AUTH_INSECURE_SERVICE_KEY_TYPE)`
