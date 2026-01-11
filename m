From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] holo-cli: 0.5.0-unstable-2025-09-22 -> 0.5.0-unstable-2026-01-03
Date: Sun, 11 Jan 2026 07:45:33 +0000
Message-ID: <478748.c3734193245@nixpkgs.nixlore.dev>
In-Reply-To: <478748@nixpkgs.nixlore.dev>
References: <478748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478748#issuecomment-3734193245
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @eljamm could you test the changes using tests in NGIpkgs?

The `ietf-ospfv3` test is failing with:
```shellSession
$ nix build --override-input nixpkgs "github:NixOS/nixpkgs?ref=pull/478748/merge" github:ngi-nix/ngipkgs#checks.x86_64-linux.projects/holo/nixos/tests/ietf-ospfv3 -L
vm-test-run-holo> machine: (finished: waiting for TCP port 50051 on localhost, in 0.12 seconds)
vm-test-run-holo> machine: must succeed: holo-cli -c 'show running format json'
vm-test-run-holo> machine # [   14.732722] systemd[888]: Listening on D-Bus User Message Bus Socket.
vm-test-run-holo> machine # [   14.735708] systemd[888]: Reached target Sockets.
vm-test-run-holo> machine # [   14.737335] systemd[888]: Reached target Basic System.
vm-test-run-holo> machine # [   14.740556] systemd[1]: Started User Manager for UID 0.
vm-test-run-holo> machine # [   14.743499] systemd[888]: Run user-specific NixOS activation was skipped because of an unmet condition check (ConditionUser=!@system).
vm-test-run-holo> machine # [   14.748351] systemd[888]: Reached target Main User Target.
vm-test-run-holo> machine # [   14.749953] systemd[888]: Startup finished in 537ms.
vm-test-run-holo> machine # [   14.752354] systemd[1]: Started Session 1 of User root.
vm-test-run-holo> machine # [   14.754928] systemd[1]: Startup finished in 3.696s (kernel) + 11.045s (userspace) = 14.742s.
vm-test-run-holo> machine # [   14.767381] login[966]: ROOT LOGIN  on '/dev/tty1'
vm-test-run-holo> machine # 
vm-test-run-holo> machine # thread 'main' (962) panicked at src/session.rs:74:10:
vm-test-run-holo> machine # Failed to parse data tree: Error { errcode: 3, msg: Some("Invalid LYB format version \"0x4\", expected \"0x0\"."), path: None, apptag: None }
vm-test-run-holo> machine # note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
vm-test-run-holo> machine: output:
vm-test-run-holo> !!! Traceback (most recent call last):
vm-test-run-holo> !!!   File "<string>", line 17, in <module>
vm-test-run-holo> !!!     machine.succeed("holo-cli -c 'show running format json'")
vm-test-run-holo> !!! 
vm-test-run-holo> !!! RequestedAssertionFailed: command `holo-cli -c 'show running format json'` failed (exit code 101)
vm-test-run-holo> cleanup
vm-test-run-holo> kill machine (pid 9)
vm-test-run-holo> qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/bin/python3.13)
vm-test-run-holo> vde_switch: EOF data port: Interrupted system call
vm-test-run-holo> kill vlan (pid 7)
vm-test-run-holo> vde_switch: EOF on stdin, cleaning up and exiting
vm-test-run-holo> vde_switch: Caught signal 15, cleaning up and exiting
vm-test-run-holo> (finished: cleanup, in 0.02 seconds)
```
