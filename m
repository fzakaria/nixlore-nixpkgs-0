From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] jellyfin: backport two security fixes from 12.0
Date: Fri, 25 Sep 2026 14:15:24 +0000
Message-ID: <566858.c5833885106@nixpkgs.nixlore.dev>
In-Reply-To: <566858@nixpkgs.nixlore.dev>
References: <566858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566858#issuecomment-5833885106
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566858 --tests`
Commit: `01af74ec61637750ae15b6cdb69a564408905df2`

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- jellyfin.tests.smoke-test

  :white_check_mark: 1 package built:

- jellyfin

---
### `aarch64-linux`

  :white_check_mark: 1 test built:

- jellyfin.tests.smoke-test

  :white_check_mark: 1 package built:

- jellyfin

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- jellyfin.tests.smoke-test

  :white_check_mark: 1 package built:

- jellyfin

---

jellyfin.tests.smoke-test
<pre>machine: must succeed: mktemp -d -p /var/lib/jellyfin
machine: (finished: must succeed: mktemp -d -p /var/lib/jellyfin, in 0.02 seconds)
machine: must succeed: chmod 755 &#x27;/var/lib/jellyfin/tmp.Ra3eZUy0UP&#x27;
machine: (finished: must succeed: chmod 755 &#x27;/var/lib/jellyfin/tmp.Ra3eZUy0UP&#x27;, in 0.02 seconds)
machine: must succeed: ffmpeg -f lavfi -i testsrc2=duration=5 &#x27;/var/lib/jellyfin/tmp.Ra3eZUy0UP/Big Buck Bunny (2008) [1080p].mkv&#x27;
machine # bash: line 1: /run/current-system/sw/bin/ffmpeg: cannot execute binary file: Exec format error
machine: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 141, in &lt;module&gt;
!!!     machine.succeed(f&quot;ffmpeg -f lavfi -i testsrc2=duration=5 &#x27;{videofile}&#x27;&quot;)
!!!
!!! RequestedAssertionFailed: command `ffmpeg -f lavfi -i testsrc2=duration=5 &#x27;/var/lib/jellyfin/tmp.Ra3eZUy0UP/Big Buck Bunny (2008) [1080p].mkv&#x27;` failed (exit code 126)
cleanup
kill QemuMachine (pid 81323)
machine # qemu-system-aarch64: terminating on signal 15 from pid 81308 (&lt;unknown process&gt;)
kill QemuMachine (pid 81739)
machineWithForceConfig # qemu-system-aarch64: terminating on signal 15 from pid 81308 (&lt;unknown process&gt;)
kill QemuMachine (pid 81524)
machineWithTranscoding # qemu-system-aarch64: terminating on signal 15 from pid 81308 (&lt;unknown process&gt;)
(finished: cleanup, in 0.03 seconds)</pre>
