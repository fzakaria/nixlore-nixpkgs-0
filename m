From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: 0.51.1 -> 0.52.0
Date: Tue, 16 Dec 2025 21:40:36 +0000
Message-ID: <471453.c3662495548@nixpkgs.nixlore.dev>
In-Reply-To: <471453@nixpkgs.nixlore.dev>
References: <471453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471453#issuecomment-3662495548
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 471453 --additional-package vector.tests`
Commit: `90be4a2cf36dd1848a86c60b0ff2fc803b235f21`

---
### `x86_64-linux`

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
### `aarch64-linux`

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

Error logs: `x86_64-linux`

vector.tests.vector.journald-clickhouse
<pre>clickhouse # [  918.700536] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
clickhouse # [  918.702947] systemd[1]: Finished Cleanup of Temporary Directories.
vector # [  904.754741] systemd[1]: Starting Cleanup of Temporary Directories...
vector # [  904.857635] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
vector # [  904.860225] systemd[1]: Finished Cleanup of Temporary Directories.
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 23, in &lt;module&gt;
!!!     clickhouse.wait_until_succeeds(
!!!
!!! RequestedAssertionFailed: action timed out after 900 tries with one-second pause in-between
cleanup
kill machine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill machine (pid 47)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 9)
vde_switch: vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.01 seconds)</pre>
