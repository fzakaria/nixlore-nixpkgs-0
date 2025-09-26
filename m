From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/incus,incus{,-lts}: add multi-platform incus-agent support
Date: Fri, 26 Sep 2025 19:39:23 +0000
Message-ID: <446389.c3340221016@nixpkgs.nixlore.dev>
In-Reply-To: <446389@nixpkgs.nixlore.dev>
References: <446389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446389#issuecomment-3340221016
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446389 --checkout commit --additional-package nixosTests.incus.virtual-machine --additional-package nixosTests.incus-lts.virtual-machine`
Commit: `1368a8174d78a9e1c1cbe09a737bf7829352aad1`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- nixosTests.incus-lts.virtual-machine

  :white_check_mark: 1 test built:

- nixosTests.incus.virtual-machine

  :white_check_mark: 6 packages built:

- incus
- incus-lts
- incus-lts.agent_loader
- incus-lts.doc
- incus.agent_loader
- incus.doc

---

Error logs: `x86_64-linux`

nixosTests.incus-lts.virtual-machine
<pre>machine # [  339.184711] systemd[1]: Failed to start Incus initialization with preseed file.
(finished: subtest: Stopping all running instances, in 0.73 seconds)
subtest: virtual-machine can launch CSM (BIOS)
machine: must succeed: incus init csm --vm --empty -c security.csm=true -c security.secureboot=false
machine: (finished: must succeed: incus init csm --vm --empty -c security.csm=true -c security.secureboot=false, in 0.14 seconds)
machine: must succeed: incus start csm
machine # Error: Failed pre-start check for device &quot;eth0&quot;: Network &quot;incusbr0&quot; unavailable on this server
machine # Try `incus info --show-log csm` for more info
machine: output:
!!! Test &quot;virtual-machine can launch CSM (BIOS)&quot; failed with error: &quot;command `incus start csm` failed (exit code 1)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 187, in &lt;module&gt;
!!!     machine.succeed(&quot;incus start csm&quot;)
!!!
!!! RequestedAssertionFailed: command `incus start csm` failed (exit code 1)
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 0.01 seconds)</pre>
