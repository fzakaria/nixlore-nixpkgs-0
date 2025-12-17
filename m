From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] vector: 0.51.1 -> 0.52.0
Date: Wed, 17 Dec 2025 23:02:04 +0000
Message-ID: <471678.c3667525912@nixpkgs.nixlore.dev>
In-Reply-To: <471678@nixpkgs.nixlore.dev>
References: <471678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471678#issuecomment-3667525912
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 471678 --additional-package vector.tests`
Commit: `0d48f848042f7ecd1204a1627afbaa98806ff144`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- vector.tests.vector.syslog-quickwit

  :white_check_mark: 7 packages built:

- vector
- vector.tests.vector.api
- vector.tests.vector.caddy-clickhouse
- vector.tests.vector.dnstap
- vector.tests.vector.file-sink
- vector.tests.vector.journald-clickhouse
- vector.tests.vector.nginx-clickhouse

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- vector.tests.vector.syslog-quickwit

  :x: 1 package failed to build:

- vector.tests.vector.journald-clickhouse

  :white_check_mark: 6 packages built:

- vector
- vector.tests.vector.api
- vector.tests.vector.caddy-clickhouse
- vector.tests.vector.dnstap
- vector.tests.vector.file-sink
- vector.tests.vector.nginx-clickhouse

---

Error logs: `aarch64-linux`

vector.tests.vector.journald-clickhouse
<pre>clickhouse # [   57.620070] clickhouse-server[824]: 23. start_thread @ 0x00000000000901ec
clickhouse # [   57.649340] clickhouse-server[824]: 24. thread_start @ 0x000000000010034c
clickhouse # [  928.079751] systemd[1]: Starting Cleanup of Temporary Directories...
clickhouse # [  928.194248] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
clickhouse # [  928.204310] systemd[1]: Finished Cleanup of Temporary Directories.
vector # [  922.567305] systemd[1]: Starting Cleanup of Temporary Directories...
vector # [  922.685374] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
vector # [  922.695325] systemd[1]: Finished Cleanup of Temporary Directories.
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 23, in &lt;module&gt;
!!!     clickhouse.wait_until_succeeds(
!!!
!!! RequestedAssertionFailed: action timed out after 900 tries with one-second pause in-between
cleanup
kill machine (pid 9)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/lp1pfxqrslwn57x9n4lfvwfsmqdkvwhj-python3-3.13.9/bin/python3.13)
kill machine (pid 42)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/lp1pfxqrslwn57x9n4lfvwfsmqdkvwhj-python3-3.13.9/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 0.04 seconds)</pre>
