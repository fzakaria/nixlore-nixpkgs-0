From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: fix build with arrow 20
Date: Sun, 20 Jul 2025 14:27:37 +0000
Message-ID: <426609.c3094569101@nixpkgs.nixlore.dev>
In-Reply-To: <426609@nixpkgs.nixlore.dev>
References: <426609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426609#issuecomment-3094569101
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426609`

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/16399372226

---
### `x86_64-linux` (sandbox = true)

  :x: 4 packages failed to build:

- ceph.passthru.tests.ceph-multi-node
- ceph.passthru.tests.ceph-single-node
- ceph.passthru.tests.ceph-single-node-bluestore
- ceph.passthru.tests.ceph-single-node-bluestore-dmcrypt

---

Error logs: `x86_64-linux`

ceph.passthru.tests.ceph-multi-node
<pre>osd2 # [  936.546267] systemd[1]: Finished Cleanup of Temporary Directories.
osd1 # [  941.236740] systemd[1]: Starting Cleanup of Temporary Directories...
osd1 # [  941.545262] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
osd1 # [  941.551772] systemd[1]: Finished Cleanup of Temporary Directories.
!!! Traceback (most recent call last):
!!!   File "<string>", line 82, in <module>
!!!     monA.wait_until_succeeds("ceph -s | grep 'HEALTH_OK'")
!!!
!!! RequestedAssertionFailed: action timed out after 900 tries with one-second pause in-between
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/bin/python3.13)
kill machine (pid 35)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/bin/python3.13)
kill machine (pid 60)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/bin/python3.13)
kill machine (pid 92)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 0.05 seconds)</pre>

ceph.passthru.tests.ceph-single-node
<pre>monA # [  200.062364] ceph-osd[4683]: 2025-07-20T13:51:28.162+0000 7f6c624f76c0 -1 osd.0 0 waiting for initial osdmap
monA # [  200.092419] ceph-osd[4730]: 2025-07-20T13:51:28.191+0000 7fc3e10e86c0 -1 osd.2 6 set_numa_affinity unable to identify public interface '' numa node: (2) No such file or directory
monA # [  200.288763] ceph-osd[4683]: 2025-07-20T13:51:28.383+0000 7f6c5e2e86c0 -1 osd.0 6 set_numa_affinity unable to identify public interface '' numa node: (2) No such file or directory
monA: (finished: waiting for success: ceph osd stat | grep -e '3 osds: 3 up[^,]*, 3 in', in 33.76 seconds)
monA: waiting for success: ceph -s | grep 'mgr: a(active,'
monA: (finished: waiting for success: ceph -s | grep 'mgr: a(active,', in 1.85 seconds)
monA: waiting for success: ceph -s | grep 'HEALTH_OK'
monA # [  921.373771] systemd[1]: Starting Cleanup of Temporary Directories...
monA # [  921.910249] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
monA # [  921.920742] systemd[1]: Finished Cleanup of Temporary Directories.
!!! Traceback (most recent call last):
!!!   File "<string>", line 63, in <module>
!!!     monA.wait_until_succeeds("ceph -s | grep 'HEALTH_OK'")
!!!
!!! RequestedAssertionFailed: action timed out after 900 tries with one-second pause in-between
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 0.00 seconds)</pre>

ceph.passthru.tests.ceph-single-node-bluestore
<pre>monA # [  203.697350] ceph-osd[4708]: 2025-07-20T13:51:30.642+0000 7f27ffee86c0 -1 osd.2 6 set_numa_affinity unable to identify public interface '' numa node: (2) No such file or directory
monA # [  203.800904] ceph-osd[4661]: 2025-07-20T13:51:30.750+0000 7f3a9e8e86c0 -1 osd.0 6 set_numa_affinity unable to identify public interface '' numa node: (2) No such file or directory
monA # [  203.817135] ceph-osd[4684]: 2025-07-20T13:51:30.766+0000 7f35b83f06c0 -1 osd.1 6 set_numa_affinity unable to identify public interface '' numa node: (2) No such file or directory
monA: (finished: waiting for success: ceph osd stat | grep -e '3 osds: 3 up[^,]*, 3 in', in 34.02 seconds)
monA: waiting for success: ceph -s | grep 'mgr: a(active,'
monA: (finished: waiting for success: ceph -s | grep 'mgr: a(active,', in 1.98 seconds)
monA: waiting for success: ceph -s | grep 'HEALTH_OK'
monA # [  903.105937] systemd[1]: Starting Cleanup of Temporary Directories...
monA # [  903.824273] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
monA # [  903.836326] systemd[1]: Finished Cleanup of Temporary Directories.
!!! Traceback (most recent call last):
!!!   File "<string>", line 63, in <module>
!!!     monA.wait_until_succeeds("ceph -s | grep 'HEALTH_OK'")
!!!
!!! RequestedAssertionFailed: action timed out after 900 tries with one-second pause in-between
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 0.01 seconds)</pre>

ceph.passthru.tests.ceph-single-node-bluestore-dmcrypt
<pre>ceph # [  258.424253] ceph-mgr[5776]: Improvements in the case of bugs are welcome, but is not on the NumPy roadmap, and full support may require significant effort to achieve.
ceph # [  258.430655] ceph-mgr[5776]:   import numpy as np
ceph: (finished: waiting for success: ceph -s | grep 'mgr: ceph(active,', in 82.58 seconds)
ceph: waiting for success: ceph osd stat | grep -e '3 osds: 3 up[^,]*, 3 in'
ceph # [  263.149738] ceph-mgr[5776]: 2025-07-20T13:52:30.365+0000 7f222d1fd6c0 -1 mgr.server handle_report got status from non-daemon mon.0
ceph: (finished: waiting for success: ceph osd stat | grep -e '3 osds: 3 up[^,]*, 3 in', in 1.34 seconds)
ceph: waiting for success: ceph -s | grep 'HEALTH_OK'
ceph # [  939.396890] systemd[1]: Starting Cleanup of Temporary Directories...
ceph # [  940.057828] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
ceph # [  940.065266] systemd[1]: Finished Cleanup of Temporary Directories.
!!! Traceback (most recent call last):
!!!   File "<string>", line 71, in <module>
!!!     ceph.wait_until_succeeds("ceph -s | grep 'HEALTH_OK'")
!!!
!!! RequestedAssertionFailed: action timed out after 900 tries with one-second pause in-between
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 0.01 seconds)</pre>

---
### `aarch64-linux` (sandbox = true)

  :x: 4 packages failed to build:

- ceph.passthru.tests.ceph-multi-node
- ceph.passthru.tests.ceph-single-node
- ceph.passthru.tests.ceph-single-node-bluestore
- ceph.passthru.tests.ceph-single-node-bluestore-dmcrypt
