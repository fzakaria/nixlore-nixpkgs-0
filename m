From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repath-studio: fix nixos test
Date: Wed, 25 Mar 2026 05:27:56 +0000
Message-ID: <503262.c4123810149@nixpkgs.nixlore.dev>
In-Reply-To: <503262@nixpkgs.nixlore.dev>
References: <503262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503262#issuecomment-4123810149
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503262 -p nixosTests.repath-studio`
Commit: [`4440eb6df75a70ebcfa66146173745bbaeee76d8`](https://github.com/NixOS/nixpkgs/commit/4440eb6df75a70ebcfa66146173745bbaeee76d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4440eb6df75a70ebcfa66146173745bbaeee76d8..pull/503262/head))
Merge: [`ab7bca1c6f56318b3217023cc03c258359047d41`](https://github.com/NixOS/nixpkgs/commit/ab7bca1c6f56318b3217023cc03c258359047d41)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/23526194783

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.repath-studio

---

Error logs: `x86_64-linux`

nixosTests.repath-studio
<pre>machine # [  107.775513] su[1232]: pam_unix(su:session): session opened for user alice(uid=1000) by (uid=0)
machine # [  107.961624] su[1232]: pam_unix(su:session): session closed for user alice
machine: (finished: must succeed: su - alice -c &#x27;DISPLAY=:0 xdotool mousemove --sync 975 745 click 1&#x27;, in 0.31 seconds)
machine: must succeed: sleep 2
machine: (finished: must succeed: sleep 2, in 2.05 seconds)
machine: must succeed: cat /tmp/saved.rps
machine # cat: /tmp/saved.rps: No such file or directory
machine: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 17, in &lt;module&gt;
!!!     print(machine.succeed(&quot;cat /tmp/saved.rps&quot;))
!!!
!!! RequestedAssertionFailed: command `cat /tmp/saved.rps` failed (exit code 1)
cleanup
kill QemuMachine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: (finished: cleanup, in 0.00 seconds)
Caught signal 15, cleaning up and exiting</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nixosTests.repath-studio

---

Error logs: `aarch64-linux`

nixosTests.repath-studio
<pre>machine # [  305.034658] systemd[1]: Starting Hostname Service...
machine # [  305.965216] systemd[1]: Started Hostname Service.
machine # [  306.011542] dbus-daemon[688]: [system] Successfully activated service &#x27;org.freedesktop.hostname1&#x27;
machine: (finished: must succeed: sleep 2, in 2.27 seconds)
machine: must succeed: cat /tmp/saved.rps
machine # cat: /tmp/saved.rps: No such file or directory
machine: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 17, in &lt;module&gt;
!!!     print(machine.succeed(&quot;cat /tmp/saved.rps&quot;))
!!!
!!! RequestedAssertionFailed: command `cat /tmp/saved.rps` failed (exit code 1)
cleanup
kill QemuMachine (pid 11)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.00 seconds)</pre>
