From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpd: 2.3.9 -> 2.3.10
Date: Sun, 02 Aug 2026 18:32:42 +0000
Message-ID: <542038.r4839438485@nixpkgs.nixlore.dev>
In-Reply-To: <542038@nixpkgs.nixlore.dev>
References: <542038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542038#pullrequestreview-4839438485
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test failures are pre-existing, let's merge.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 542038 --additional-package miniupnpd.tests`
Commit: `21bd18d769409117dc732aa80934f7377759eba0`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- miniupnpd.tests.bittorrent-integration
- miniupnpd.tests.upnp.iptables

  :white_check_mark: 3 packages built:

- miniupnpd
- miniupnpd-nftables
- miniupnpd.tests.upnp.nftables

---

miniupnpd.tests.bittorrent-integration
<pre>router # [  310.597265] systemd[1]: miniupnpd.service: start operation timed out. Terminating.
router # [  310.612041] systemd[1]: miniupnpd.service: Failed with result &#x27;timeout&#x27;.
router # [  310.613794] systemd[1]: Failed to start MiniUPnP daemon.
router # [  310.615071] systemd[1]: Reached target Multi-User System.
router # [  310.616158] systemd[1]: Startup finished in 897ms (kernel) + 3.773s (initrd) + 5min 5.931s (userspace) = 5min 10.601s.
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 6, in &lt;module&gt;
!!!     router.wait_for_unit(&quot;miniupnpd&quot;)
!!!
!!! RequestedAssertionFailed: unit &quot;miniupnpd&quot; reached state &quot;failed&quot;
cleanup
kill QemuMachine (pid 53)
client1 # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/bin/python3.14)
kill QemuMachine (pid 54)
client2 # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/bin/python3.14)
kill QemuMachine (pid 56)
router # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/bin/python3.14)
kill QemuMachine (pid 55)
tracker # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/bin/python3.14)
(finished: cleanup, in 0.31 seconds)</pre>

miniupnpd.tests.upnp.iptables
<pre>router # [   16.582662] systemd[1]: Reached target Network is Online.
router # [   16.585194] systemd[1]: Startup finished in 886ms (kernel) + 3.735s (initrd) + 11.963s (userspace) = 16.584s.
router: waiting for unit network-online.target
router: (finished: waiting for unit network-online.target, in 0.05 seconds)
router: waiting for unit firewall.service
router: (finished: waiting for unit firewall.service, in 0.03 seconds)
router: waiting for unit miniupnpd
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 8, in &lt;module&gt;
!!!     router.wait_for_unit(&quot;miniupnpd&quot;)
!!!
!!! RequestedAssertionFailed: unit &quot;miniupnpd&quot; reached state &quot;failed&quot;
cleanup
kill QemuMachine (pid 52)
client1 # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/bin/python3.14)
kill QemuMachine (pid 53)
client2 # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/bin/python3.14)
kill QemuMachine (pid 54)
router # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/bin/python3.14)
(finished: cleanup, in 0.30 seconds)</pre>
