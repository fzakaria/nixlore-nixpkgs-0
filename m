From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] starship: 1.24.1 -> 1.24.2
Date: Thu, 01 Jan 2026 20:46:16 +0000
Message-ID: <475474.c3704092660@nixpkgs.nixlore.dev>
In-Reply-To: <475474@nixpkgs.nixlore.dev>
References: <475474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475474#issuecomment-3704092660
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review.

Command: `nixpkgs-review pr 475474 --additional-package starship.tests`
Commit: `8d5d92229fbd2ada3328c05b3a7cd752a198c5b7`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- starship
- starship.tests.starship

---
### `aarch64-linux`

  :x: 1 package failed to build:

- starship.tests.starship

  :white_check_mark: 1 package built:

- starship

---

Error logs: `aarch64-linux`

starship.tests.starship
<pre>machine: (finished: waiting for unit default.target, in 27.55 seconds)
machine: must succeed: expect-bash
machine: (finished: must succeed: expect-bash, in 0.62 seconds)
machine: must succeed: expect-fish
machine: (finished: must succeed: expect-fish, in 4.17 seconds)
machine: must succeed: expect-zsh
machine: output: spawn env TERM=xterm zsh -i

zsh failed to display Starship

!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 6, in &lt;module&gt;
!!!     machine.succeed(&quot;expect-zsh&quot;)
!!!
!!! RequestedAssertionFailed: command `expect-zsh` failed (exit code 1)
cleanup
kill machine (pid 11)
qemu-system-aarch64: terminating on signal 15 from pid 8 (/nix/store/lp1pf)
kill vlan (pid 9)
(finished: cleanup, in 0.01 seconds)</pre>

---

I ran the aarch64 test manually a few times and zsh finally passed. It is timing out at 10 seconds. Now *why* it's taking multiple seconds for fish and over ten seconds for zsh, I can't say.
```
machine: waiting for unit default.target
machine # <starship>
machine #
machine # <starship>
machine: (finished: waiting for unit default.target, in 0.29 seconds)
machine: must succeed: expect-bash
machine #
machine # <starship>
machine #
machine # <starship>
machine: (finished: must succeed: expect-bash, in 0.47 seconds)
machine: must succeed: expect-fish
machine #
machine # <starship>
machine #
machine # <starship>
machine: (finished: must succeed: expect-fish, in 2.99 seconds)
machine: must succeed: expect-zsh
machine #
machine # <starship>
machine #
machine # <starship>
machine: (finished: must succeed: expect-zsh, in 9.18 seconds)
```
