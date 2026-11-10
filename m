From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/logkeys: fix failure
Date: Tue, 10 Nov 2026 20:17:05 +0000
Message-ID: <561043.c6778214917@nixpkgs.nixlore.dev>
In-Reply-To: <561043@nixpkgs.nixlore.dev>
References: <561043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561043#issuecomment-6778214917
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561043 --package nixosTests.logkeys`
Commit: `3700e6b8892ca7dc95fbd06ed504a2b7ba8e8ec1`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.logkeys

---

Error logs: `x86_64-linux`

nixosTests.logkeys
<pre>machine # [    9.095712] dhcpcd[691]: eth0: IAID 00:12:34:56
machine # [    9.096905] dhcpcd[691]: eth0: adding address fe80::5054:ff:fe12:3456
machine # [    9.183260] systemd-vconsole-setup[703]: Configuration of first virtual console was skipped, ignoring remaining ones.
machine # [    9.186744] systemd[1]: Finished Virtual Console Setup.
[10.37s] machine: (finished: waiting for unit getty@tty1.service, in 10.37 seconds)
[10.37s] machine: waiting for success: pgrep -f &#x27;agetty.*tty1&#x27;
[10.40s] machine: (finished: waiting for success: pgrep -f &#x27;agetty.*tty1&#x27;, in 0.03 seconds)
[10.40s] machine: waiting for unit logkeys.service
[10.42s] !!! Traceback (most recent call last):
[10.42s] !!!   File &quot;&lt;string&gt;&quot;, line 3, in &lt;module&gt;
[10.42s] !!!     machine.wait_for_unit(&quot;logkeys.service&quot;)
[10.42s] !!!
[10.42s] !!! RequestedAssertionFailed: unit &quot;logkeys.service&quot; reached state &quot;failed&quot;
[10.42s] cleanup
[10.42s] kill QemuMachine (pid 45)
machine # qemu-system-x86_64: terminating on signal 15 from pid 45 (/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14)
machine # [2026-11-10T20:16:34Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-11-10T20:16:34Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-11-10T20:16:34Z INFO  virtiofsd] Client disconnected, shutting down
[10.49s] (finished: cleanup, in 0.07 seconds)</pre>
