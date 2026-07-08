From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] nixos/incus: fix incus containers being wrongly restarted on package update whilst softDaemonRestart is set
Date: Wed, 08 Jul 2026 12:54:05 +0000
Message-ID: <539550.c4914980404@nixpkgs.nixlore.dev>
In-Reply-To: <539550@nixpkgs.nixlore.dev>
References: <539550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539550#issuecomment-4914980404
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 539550 --additional-package incus.tests --additional-package incus-lts.tests`
Commit: `ce9342a2531e3f501c6bf291ced9c3f1cf9b6cce`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- incus-lts.tests

  :white_check_mark: 1 package built:

- incus.tests

---

incus-lts.tests
<pre>server # [   22.557295] ovs-system: left promiscuous mode
server # [   22.354967] dhcpcd[722]: ovs-system: carrier lost
server # [   22.358744] systemd[1]: incus-preseed.service: Main process exited, code=exited, status=1/FAILURE
server # [   22.360868] systemd[1]: incus-preseed.service: Failed with result &#x27;exit-code&#x27;.
server # [   22.364943] systemd[1]: Failed to start Incus initialization with preseed file.
server # [   22.367129] systemd[1]: Startup finished in 864ms (kernel) + 3.639s (initrd) + 17.858s (userspace) = 22.362s.
!!! Test &quot;Wait for startup&quot; failed with error: &quot;unit &quot;incus-preseed.service&quot; reached state &quot;failed&quot;&quot;
server # [   22.400078] dhcpcd[722]: ovs-system: deleting address fe80::9847:b6ff:feeb:e5b3
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 93, in &lt;module&gt;
!!!     server = IncusHost(machine)
!!!   File &quot;&lt;string&gt;&quot;, line 8, in __init__
!!!     base.wait_for_unit(&quot;incus-preseed.service&quot;)
!!!
!!! RequestedAssertionFailed: unit &quot;incus-preseed.service&quot; reached state &quot;failed&quot;
cleanup
kill QemuMachine (pid 14)
server # [   22.401622] dhcpcd[722]: ovs-systqemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/l9k0anq0z7zz81zcwy035jfwap9ga6rl-python3-3.13.13/bin/python3.13)
server # e
(finished: cleanup, in 0.14 seconds)</pre>
