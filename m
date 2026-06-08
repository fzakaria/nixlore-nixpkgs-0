From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] misskey: 2025.12.2 -> 2026.5.4
Date: Mon, 08 Jun 2026 14:20:29 +0000
Message-ID: <529531.c4649941200@nixpkgs.nixlore.dev>
In-Reply-To: <529531@nixpkgs.nixlore.dev>
References: <529531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529531#issuecomment-4649941200
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529531 -a misskey.passthru.tests`
Commit: [`d29966770587e00461fc8c5109bf65db67011974`](https://github.com/NixOS/nixpkgs/commit/d29966770587e00461fc8c5109bf65db67011974) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d29966770587e00461fc8c5109bf65db67011974..pull/529531/head))
Merge: [`44ea3b0a44826321fe4f12d56d8654064306bf99`](https://github.com/NixOS/nixpkgs/commit/44ea3b0a44826321fe4f12d56d8654064306bf99)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/27142779404

---
### `x86_64-linux`

  :x: 1 package failed to build:

- misskey.passthru.tests.misskey

  :white_check_mark: 1 package built:

- misskey

---

Error logs: `x86_64-linux`

misskey.passthru.tests.misskey
<pre>machine # [   18.916967] systemd[1]: Reached target Multi-User System.
machine # [   18.919821] systemd[1]: Startup finished in 1.184s (kernel) + 4.385s (initrd) + 13.349s (userspace) = 18.919s.
machine: (finished: waiting for unit misskey.service, in 20.66 seconds)
machine: waiting for TCP port 61812 on localhost
machine # [   20.672302] misskey[1350]: [ERROR] EROFS: read-only file system, open &#x27;/nix/store/vxkk5x635s7dxi5383cmw6w5alwrzpk8-misskey-2026.5.4/data/_tmp_1350_9e84dcf91534ad2e9a21e74448a0978c&#x27;
machine # [   20.675672] misskey[1350]: For help, run: pnpm help run
machine # [   20.697732] systemd[1]: misskey.service: Main process exited, code=exited, status=1/FAILURE
machine # [   20.700221] systemd[1]: misskey.service: Failed with result &#x27;exit-code&#x27;.
machine # [   20.704155] systemd[1]: misskey.service: Consumed 1.255s CPU time over 1.863s wall clock time, 123.6M memory peak.
machine # [  315.599810] postgres[1245]: [1245] LOG:  checkpoint starting: time
machine # [  413.505615] postgres[1245]: [1245] LOG:  checkpoint complete: wrote 977 buffers (6.0%); 0 WAL file(s) added, 0 removed, 0 recycled; write=97.856 s, sync=0.040 s, total=97.906 s; sync files=317, longest=0.002 s, average=0.001 s; distance=4530 kB, estimate=4530 kB; lsn=0/1959648, redo lsn=0/19595B8
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 2, in &lt;module&gt;
!!!     machine.wait_for_open_port(61812)
!!!
!!! RequestedAssertionFailed: action timed out after 900.32 seconds (timeout=900)
cleanup
kill QemuMachine (pid 12)
machine # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13)
(finished: cleanup, in 0.08 seconds)</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- misskey.passthru.tests.misskey

  :white_check_mark: 1 package built:

- misskey

---

Error logs: `aarch64-linux`

misskey.passthru.tests.misskey
<pre>machine # [  357.847200] systemd[1]: Started backdoor.service.
machine # [  357.877124] systemd[1]: Reached target Multi-User System.
machine # [  357.913019] systemd[1]: Startup finished in 4.501s (kernel) + 1min 2.533s (initrd) + 4min 50.876s (userspace) = 5min 57.911s.
machine # [  358.451756] (udev-worker)[1859]: Network interface NamePolicy= disabled on kernel command line.
machine # connecting to host...
machine # [  359.237696] (udev-worker)[1865]: eth1: Config file /etc/systemd/network/40-eth1.link is applied to device based on potentially unpredictable interface name.
machine # [  359.258907] (udev-worker)[1865]: Network interface NamePolicy= disabled on kernel command line.
machine: Guest shell says: b&#x27;Spawning backdoor root shell...\n&#x27;
machine: connected to guest root shell
machine: (connecting took 359.91 seconds)
machine: (finished: waiting for the VM to finish booting, in 360.23 seconds)
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
!!!     machine.wait_for_unit(&quot;misskey.service&quot;)
!!!
!!! RequestedAssertionFailed: unit &quot;misskey.service&quot; reached state &quot;failed&quot;
cleanup
kill QemuMachine (pid 12)
machine # qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/lqn6mbgzzdrqq2qkwddcmxj9z6amdd86-python3-3.13.13/bin/python3.13)
(finished: cleanup, in 0.09 seconds)</pre>
