From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rancher: fix multi node test
Date: Sun, 05 Apr 2026 17:46:10 +0000
Message-ID: <505225.r4059689589@nixpkgs.nixlore.dev>
In-Reply-To: <505225@nixpkgs.nixlore.dev>
References: <505225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505225#pullrequestreview-4059689589
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The RKE2 test fails due to #506579, should be safe to ignore.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 505225 --package k3s.tests.multi-node --additional-package rke2.tests.multi-node`
Commit: `113f9f04fc86094d70074934e5b421d51205d96e`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- rke2.tests.multi-node

  :white_check_mark: 1 package built:

- k3s.tests.multi-node

---

Error logs: `x86_64-linux`

rke2.tests.multi-node
<pre>!!!   File &quot;&lt;string&gt;&quot;, line 5, in &lt;module&gt;
!!!     m.wait_for_unit(&quot;rke2-server&quot;)
!!!
!!! RequestedAssertionFailed: action timed out after 900.43 seconds (timeout=900)
cleanup
kill QemuMachine (pid 13)
server2 # [  898.544469] systemd[1]: rke2-server.service: Scheduled restart job, restart counter is at 167.
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13)
server2 # [  898.550802] systemd[1]: Starting rke2 service...
vde_switch: EOF data port: Interrupted system call
kill QemuMachine (pid 14)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill QemuMachine (pid 15)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.04 seconds)</pre>

Reviewed-by: maevii <maevii@users.noreply.github.com>
