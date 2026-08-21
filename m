From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/scion: use new json schema and update CLI flags
Date: Fri, 21 Aug 2026 15:39:43 +0000
Message-ID: <555078.c5372019923@nixpkgs.nixlore.dev>
In-Reply-To: <555078@nixpkgs.nixlore.dev>
References: <555078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555078#issuecomment-5372019923
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested your changes with:

```bash
nix-build -A nixosTests.scion-freestanding-deployment
```
(not daring to deviate an iota from what [the manual says](https://nixos.org/manual/nixos/unstable/#sec-running-nixos-tests)).

```
...
scion05: (finished: must succeed: /nix/store/wg41290d0ikbzv9cvclsa9hyjaxs9gbi-ping-all-scion.sh >&2, in 16.51 seconds)
(finished: run the VM test script, in 433.71 seconds)
test script finished in 433.83s
cleanup
kill QemuMachine (pid 245)
scion01 # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14)
kill QemuMachine (pid 255)
scion02 # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14)
kill QemuMachine (pid 265)
scion03 # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14)
kill QemuMachine (pid 275)
scion04 # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14)
kill QemuMachine (pid 285)
scion05 # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14)
(finished: cleanup, in 0.20 seconds)
/nix/store/0sl893dg1w7q0zhl0j0kpnb0j2n9f2kp-vm-test-run-scion-test
```

Seems that you nailed it, @stepbrobd :godmode:.

Thanks for saving my bacon!
