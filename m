From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] incus: 6.20.0 -> 6.21.0, incus-lts: 6.0.5 -> 6.0.5-unstable-2026-01-23
Date: Fri, 23 Jan 2026 20:44:19 +0000
Message-ID: <483095.c3792331688@nixpkgs.nixlore.dev>
In-Reply-To: <483095@nixpkgs.nixlore.dev>
References: <483095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483095#issuecomment-3792331688
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 483095 --additional-package incus.tests`
Commit: `7e1f8056e5b281d5e8b361b369065dfd9ad7a8ba`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- incus
- incus.agent_loader
- incus.doc
- incus.tests

---
### `aarch64-linux`

  :x: 1 package failed to build:

- incus.tests

  :white_check_mark: 3 packages built:

- incus
- incus.agent_loader
- incus.doc

---

Error logs: `x86_64-linux`

incus
<pre>github.com/lxc/incus/v6/internal/rsync
github.com/lxc/incus/v6/shared/cmd
github.com/lxc/incus/v6/cmd/incus-migrate
Incus migration tool built successfully
buildPhase completed in 2 minutes 32 seconds
Running phase: checkPhase
ok      github.com/lxc/incus/v6/cmd/generate-config     0.004s
ok      github.com/lxc/incus/v6/cmd/generate-database/db        30.581s
ok      github.com/lxc/incus/v6/cmd/generate-database/file/boilerplate  0.003s
ok      github.com/lxc/incus/v6/cmd/incus       0.068s
ok      github.com/lxc/incus/v6/cmd/incusd      1.075s
ok      github.com/lxc/incus/v6/cmd/lxc-to-incus        0.012s
ok      github.com/lxc/incus/v6/internal/filter 0.005s
ok      github.com/lxc/incus/v6/internal/iprange        0.004s
ok      github.com/lxc/incus/v6/internal/jmap   0.005s
ok      github.com/lxc/incus/v6/internal/server/apparmor        0.023s
ok      github.com/lxc/incus/v6/internal/server/auth    0.013s
signal: bus error (core dumped)
FAIL    github.com/lxc/incus/v6/internal/server/cluster 1.501s
FAIL</pre>

---

Error logs: `aarch64-linux`

incus.tests
<pre>server: must succeed: incus project show user-1000
server: (finished: must succeed: incus project show user-1000, in 0.04 seconds)
server: must fail: su - testuser bash -c &#x27;incus storage list&#x27;
server # [   50.106099] su[1990]: Successful su for testuser by root
server # [   50.128833] su[1990]: pam_unix(su:session): session opened for user testuser(uid=1000) by (uid=0)
server # [   50.180566] su[1990]: pam_unix(su:session): session closed for user testuser
!!! Test &quot;incus-user allows restricted access for users&quot; failed with error: &quot;command `su - testuser bash -c &#x27;incus storage list&#x27;` unexpectedly succeeded&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 147, in &lt;module&gt;
!!!     server.fail(&quot;su - testuser bash -c &#x27;incus storage list&#x27;&quot;)
!!!
!!! RequestedAssertionFailed: command `su - testuser bash -c &#x27;incus storage list&#x27;` unexpectedly succeeded
cleanup
kill machine (pid 11)
qemu-system-aarch64: terminating on signal 15 from pid 8 (/nix/store/ygzfhw5nxrn7qqfqmz2s9p6cikcjqqkh-python3-3.13.11/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 9)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.02 seconds)</pre>
