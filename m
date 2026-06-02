From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] reaction: 2.4.0 -> 2.4.1
Date: Tue, 02 Jun 2026 18:25:23 +0000
Message-ID: <527140.c4605818310@nixpkgs.nixlore.dev>
In-Reply-To: <527140@nixpkgs.nixlore.dev>
References: <527140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527140#issuecomment-4605818310
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527140 -a reaction.passthru.tests`
Commit: [`5544a1507d3597fa43bdd3c61a7ac4ef43cd33be`](https://github.com/NixOS/nixpkgs/commit/5544a1507d3597fa43bdd3c61a7ac4ef43cd33be) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5544a1507d3597fa43bdd3c61a7ac4ef43cd33be..pull/527140/head))
Merge: [`3dbc3622832de4ca6117806dbaf008dff9c0ad06`](https://github.com/NixOS/nixpkgs/commit/3dbc3622832de4ca6117806dbaf008dff9c0ad06)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/26838940373

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- reaction
- reaction.passthru.tests.reaction-plugin-ipset
- reaction.passthru.tests.reaction-plugin-nftables
- reaction.passthru.tests.reaction-plugin-virtual
- reaction.passthru.tests.reaction.basic
- reaction.passthru.tests.reaction.firewall
- reaction.passthru.tests.reaction.plugins

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- reaction.passthru.tests.reaction.basic
- reaction.passthru.tests.reaction.plugins

  :white_check_mark: 5 packages built:

- reaction
- reaction.passthru.tests.reaction-plugin-ipset
- reaction.passthru.tests.reaction-plugin-nftables
- reaction.passthru.tests.reaction-plugin-virtual
- reaction.passthru.tests.reaction.firewall

---

Error logs: `aarch64-linux`

reaction.passthru.tests.reaction.basic
<pre>client: connected to guest root shell
client: (connecting took 0.00 seconds)
client: (finished: waiting for the VM to finish booting, in 0.00 seconds)
server # [  313.619940] (udev-worker)[1597]: eth1: Config file /etc/systemd/network/40-eth1.link is applied to device based on potentially unpredictable interface name.
server # [  313.626524] (udev-worker)[1597]: Network interface NamePolicy= disabled on kernel command line.
server # [  313.649354] (udev-worker)[1596]: Network interface NamePolicy= disabled on kernel command line.
server # [  314.586417] systemd[1]: Condition check resulted in Virtio network device being skipped.
server # [  314.762998] systemd[1]: Starting Address configuration of eth1...
client: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 13, in &lt;module&gt;
!!!     client.succeed(f&quot;nc -w3 -z {server_addr} 22&quot;)
!!!
!!! RequestedAssertionFailed: command `nc -w3 -z 192.168.1.2 22` failed (exit code 1)
cleanup
kill QemuMachine (pid 15)
client # qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/lqn6mbgzzdrqq2qkwddcmxj9z6amdd86-python3-3.13.13/bin/python3.13)
kill QemuMachine (pid 14)
server # qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/lqn6mbgzzdrqq2qkwddcmxj9z6amdd86-python3-3.13.13/bin/python3.13)
(finished: cleanup, in 0.13 seconds)</pre>

reaction.passthru.tests.reaction.plugins
<pre>client # [  298.376214] cfg80211: failed to load regulatory.db
server: (finished: must succeed: reaction show | grep -q 192.168.1.1 || test $? -eq 1, in 0.80 seconds)
client: must succeed: nc -w3 -z 192.168.1.2 22
client: waiting for the VM to finish booting
client: Guest shell says: b&#x27;Spawning backdoor root shell...\n&#x27;
client: connected to guest root shell
client: (connecting took 0.00 seconds)
client: (finished: waiting for the VM to finish booting, in 0.00 seconds)
client: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 13, in &lt;module&gt;
!!!     client.succeed(f&quot;nc -w3 -z {server_addr} 22&quot;)
!!!
!!! RequestedAssertionFailed: command `nc -w3 -z 192.168.1.2 22` failed (exit code 1)
cleanup
kill QemuMachine (pid 14)
client # qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/lqn6mbgzzdrqq2qkwddcmxj9z6amdd86-python3-3.13.13/bin/python3.13)
kill QemuMachine (pid 15)
server # qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/lqn6mbgzzdrqq2qkwddcmxj9z6amdd86-python3-3.13.13/bin/python3.13)
(finished: cleanup, in 0.20 seconds)</pre>
