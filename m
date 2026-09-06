From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/util-linux: add tests
Date: Sun, 06 Sep 2026 21:47:00 +0000
Message-ID: <470137.c5562397892@nixpkgs.nixlore.dev>
In-Reply-To: <470137@nixpkgs.nixlore.dev>
References: <470137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470137#issuecomment-5562397892
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, strange (this is from running `util-linux.tests`):

```
error: Cannot build '/nix/store/dz9izqi6il86vglvd2yrm1bhvf9f0a6g-vm-test-run-util-linux.drv'.
       Reason: builder failed with exit code 143.
       Output paths:
         /nix/store/jcsmfim3ls6mgiqhbfwqmapjgwydlf0z-vm-test-run-util-linux
       Last 25 log lines:
       > machine # [    8.141818] systemd[1]: Finished Permit User Sessions.
       > machine # [    8.144583] systemd[1]: Started Getty on tty1.
       > machine # [    8.145665] systemd[1]: Reached target Login Prompts.
       > machine # [    8.146830] systemd[1]: Reached target Multi-User System.
       > machine # [    8.148297] systemd[1]: Startup finished in 1.080s (kernel) + 3.585s (initrd) + 3.482s (userspace) = 8.148s.
       > machine: (finished: waiting for unit multi-user.target, in 9.72 seconds)
       > machine: must succeed: mkdir /sbin
       > machine: (finished: must succeed: mkdir /sbin, in 0.02 seconds)
       > machine: must succeed: systemd-cat -t TEST -p notice util-linux-test
       > machine # [    9.040925] TEST[725]: /nix/store/n46c3q6smpq0sz8z5cjkqgap4ds0fv6k-inputDerivation-util-linux-2.42.2: line 2: declare: BASHOPTS: readonly variable
       > machine # [    9.041509] TEST[725]: /nix/store/n46c3q6smpq0sz8z5cjkqgap4ds0fv6k-inputDerivation-util-linux-2.42.2: line 16: BASH_VERSINFO: readonly variable
       > machine # [    9.042560] TEST[725]: /nix/store/n46c3q6smpq0sz8z5cjkqgap4ds0fv6k-inputDerivation-util-linux-2.42.2: line 21: declare: EUID: readonly variable
       > machine # [    9.043252] TEST[725]: /nix/store/n46c3q6smpq0sz8z5cjkqgap4ds0fv6k-inputDerivation-util-linux-2.42.2: line 43: declare: PPID: readonly variable
       > machine # [    9.043938] TEST[725]: /nix/store/n46c3q6smpq0sz8z5cjkqgap4ds0fv6k-inputDerivation-util-linux-2.42.2: line 49: declare: SHELLOPTS: readonly variable
       > machine # [    9.044924] TEST[725]: /nix/store/n46c3q6smpq0sz8z5cjkqgap4ds0fv6k-inputDerivation-util-linux-2.42.2: line 57: declare: UID: readonly variable
       > machine # [  170.760458] hrtimer: interrupt took 4236572 ns
       > machine # [  911.017320] systemd[1]: Starting Cleanup of Temporary Directories...
       > machine # [  911.089457] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
       > machine # [  911.091490] systemd[1]: Finished Cleanup of Temporary Directories.
       > timeout reached; test terminating...
       > kill QemuMachine (pid 46)
       > machine # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/bin/python3.14)
       > cleanup
       > kill QemuMachine (pid 46)
       > Terminated                 /nix/store/ircg2j3vdddqf069c5hljxcyw5058mqw-nixos-test-driver-util-linux/bin/nixos-test-driver -o $out
       For full logs, run:
         nix log /nix/store/dz9izqi6il86vglvd2yrm1bhvf9f0a6g-vm-test-run-util-linux.drv
```
