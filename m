From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 258 -> 258.1
Date: Mon, 20 Oct 2025 18:16:02 +0000
Message-ID: <453713.c3423234480@nixpkgs.nixlore.dev>
In-Reply-To: <453713@nixpkgs.nixlore.dev>
References: <453713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453713#issuecomment-3423234480
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least `nixosTests.systemd-boot.specialisation` is failing. but idk if that's a new failure
```
error: builder for '/nix/store/9hdqfip240ds2k7ys8y6gjmswpx5zwp3-vm-test-run-systemd-boot-specialisation.drv' failed with exit code 1;
       last 25 log lines:
       > machine # [   10.601258] dhcpcd[697]: eth0: leased 10.0.2.15 for 86400 seconds
       > machine # [   10.602671] dhcpcd[697]: eth0: adding route to 10.0.2.0/24
       > machine # [   10.603931] dhcpcd[697]: eth0: adding default route via 10.0.2.2
       > machine # [   10.725771] systemd[1]: Started DHCP Client.
       > machine # [   10.727101] systemd[1]: Reached target Multi-User System.
       > machine # [   10.727745] systemd[1]: Startup finished in 5.747s (firmware) + 5.231s (loader) + 1.154s (kernel) + 9.572s (userspace) = 21.706s.
       > machine: (finished: waiting for unit multi-user.target, in 22.96 seconds)
       > machine: must succeed: test -e /boot/loader/entries/nixos-generation-1-specialisation-something.conf
       > machine: (finished: must succeed: test -e /boot/loader/entries/nixos-generation-1-specialisation-something.conf, in 0.01 seconds)
       > machine: must succeed: grep -q 'title NixOS (something)' /boot/loader/entries/nixos-generation-1-specialisation-something.conf
       > machine: (finished: must succeed: grep -q 'title NixOS (something)' /boot/loader/entries/nixos-generation-1-specialisation-something.conf, in 0.02 seconds)
       > machine: must succeed: grep 'sort-key something' /boot/loader/entries/nixos-generation-1-specialisation-something.conf
       > machine: (finished: must succeed: grep 'sort-key something' /boot/loader/entries/nixos-generation-1-specialisation-something.conf, in 0.02 seconds)
       > machine: must succeed: grep 'devicetree /EFI/nixos/[a-z0-9]\{32\}.*dummy' /boot/loader/entries/nixos-generation-1-specialisation-something.conf
       > machine: output:
       > !!! Traceback (most recent call last):
       > !!!   File "<string>", line 13, in <module>
       > !!!     machine.succeed(
       > !!! 
       > !!! RequestedAssertionFailed: command `grep 'devicetree /EFI/nixos/[a-z0-9]\{32\}.*dummy' /boot/loader/entries/nixos-generation-1-specialisation-something.conf` failed (exit code 1)
       > cleanup
       > kill machine (pid 11)
       > qemu-system-aarch64: terminating on signal 15 from pid 8 (/nix/store/m0b67b3lmjcxa8aplpl75qpb26gr5vsf-python3-3.13.8/bin/python3.13)
       > kill vlan (pid 9)
       > (finished: cleanup, in 0.01 seconds)
       For full logs, run 'nix log /nix/store/9hdqfip240ds2k7ys8y6gjmswpx5zwp3-vm-test-run-systemd-boot-specialisation.drv'.

```
