From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovn: add passthru system tests; nmap: fix Ncat signal propagation
Date: Tue, 22 Sep 2026 05:11:59 +0000
Message-ID: <562650.c5771526718@nixpkgs.nixlore.dev>
In-Reply-To: <562650@nixpkgs.nixlore.dev>
References: <562650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562650#issuecomment-5771526718
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 562650 --additional-package ovn.tests`
Commit: `2cfc841574dbda409b2d30a46ff31bdfbb0ba290`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- ovn.tests.system-kernel
- ovn.tests.system-userspace

  :white_check_mark: 20 packages built:

- asn
- crowbar
- das
- embedxpl
- lazynmap
- luminaut
- nagiosPlugins.check_ssl_cert
- netpeek
- nmap
- ocsinventory-agent
- python313Packages.netmap
- python313Packages.python-nmap
- python314Packages.netmap
- python314Packages.python-nmap
- rmount
- rustscan
- tests.home-assistant-components.nmap_tracker
- unimap
- wordlists
- zenmap

---

ovn.tests.system-kernel
<pre>machine # [ 3579.444845] br1: port 1(nf-p3) entered disabled state
machine # [ 3589.744260] br0: port 2(nf-p2) entered blocking state
machine # [ 3589.746362] br0: port 2(nf-p2) entered forwarding state
machine # [ 3589.748523] br0: port 1(nf-p1) entered blocking state
machine # [ 3589.750559] br0: port 1(nf-p1) entered forwarding state
machine # [ 3596.019831] br0: port 2(nf-p2) entered disabled state
machine # [ 3596.021762] br0: port 1(nf-p1) entered disabled state
machine # [ 3596.112896] br1: port 2(nf-p4) entered blocking state
machine # [ 3596.114744] br1: port 2(nf-p4) entered forwarding state
machine # [ 3596.116795] br1: port 1(nf-p3) entered blocking state
machine # [ 3596.118666] br1: port 1(nf-p3) entered forwarding state
timeout reached; test terminating...
kill QemuMachine (pid 45)
machine # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/bin/python3.14)
cleanup
kill QemuMachine (pid 45)
machine # [2026-09-22T05:11:53Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-09-22T05:11:53Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-09-22T05:11:53Z INFO  virtiofsd] Client disconnected, shutting down
Terminated                 /nix/store/5qpyaimglv8bxz4i5yr29ms0iks96wf3-nixos-test-driver-ovn-system-tests-kernel/bin/nixos-test-driver -o $out</pre>

ovn.tests.system-userspace
<pre>
You may investigate any problem if you feel able to do so, in which
case the test suite provides a good starting point.  Its output may
be found below &#x27;tests/system-userspace-testsuite.dir&#x27;.

make: Leaving directory &#x27;/build/source&#x27;

machine # [ 2299.832416] systemd[1]: run-netns-nh.mount: Deactivated successfully.
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
!!!     machine.succeed(
!!!
!!! RequestedAssertionFailed: command `SKIP_UNSTABLE=yes make -C /build/source check-system-userspace` failed (exit code 2)
cleanup
kill QemuMachine (pid 45)
machine # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/bin/python3.14)
machine # [2026-09-22T05:02:35Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-09-22T05:02:35Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-09-22T05:02:35Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.26 seconds)</pre>
