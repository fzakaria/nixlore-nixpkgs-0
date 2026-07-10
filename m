From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixosTests.logrotate
Date: Fri, 10 Jul 2026 13:22:15 +0000
Message-ID: <540342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540342
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

I can't reproduce this:
https://hydra.nixos.org/job/nixos/unstable/nixos.tests.logrotate.x86_64-linux

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/336708368

### Relevant log output
```console
done
defaultMachine: (finished: must succeed: date -s 'now + 1 month + 1 day', in 0.11 seconds)
defaultMachine: waiting for logrotate.service: Deactivated successfully to appear on console
defaultMachine # [   13.734274] network-addresses-eth1-start[586]: adding address 2001:db8:1::1/64... done
defaultMachine # [   14.113798] mousedev: PS/2 mouse device common for all mice
defaultMachine # [   13.816606] systemd[1]: Starting Discard unused blocks on filesystems from /etc/fstab...
defaultMachine # [   13.824866] systemd[1]: Starting Logrotate Service...
defaultMachine # [   13.835970] systemd[1]: Finished Address configuration of eth1.
defaultMachine # [   14.202165] ACPI: button: Power Button [PWRF]
defaultMachine # [   14.263681] rtc_cmos 00:05: RTC can wake from S4
defaultMachine # [   13.976326] dhcpcd[598]: dhcpcd-10.3.2 starting
defaultMachine # [   14.000444] systemd[1]: Finished Extra networking commands..
defaultMachine # [   14.005186] systemd[1]: Reached target Network.
defaultMachine # [   14.351948] rtc_cmos 00:05: registered as rtc0
defaultMachine # [   14.026643] dhcpcd[666]: dev: loaded udev
defaultMachine # [   14.360995] Floppy drive(s): fd0 is 2.88M AMI BIOS
defaultMachine # [   14.035464] systemd[1]: Starting Permit User Sessions...
defaultMachine # [   14.379008] parport_pc 00:03: reported by Plug and Play ACPI
defaultMachine # [   14.394170] rtc_cmos 00:05: setting system clock to 2026-07-09T08:01:59 UTC (1783584119)
defaultMachine # [   14.397762] systemd-journald[269]: Time jumped backwards, rotating.
defaultMachine # [   14.421727] parport0: PC-style at 0x378, irq 7 [PCSPP(,...)]
defaultMachine # [   14.428942] rtc_cmos 00:05: alarms up to one day, y3k, 242 bytes nvram, hpet irqs
defaultMachine # [   14.440659] FDC 0 is a S82078B
defaultMachine # [   14.465144] 8021q: 802.1Q VLAN Support v1.8
defaultMachine # [   14.479898] 8021q: adding VLAN 0 to HW filter on device eth1
defaultMachine # [   14.180990] fstrim[626]: /: 945.6 MiB (991522816 bytes) trimmed on /dev/disk/by-label/nixos
defaultMachine # [   14.190959] systemd[1]: logrotate.service: Deactivated successfully.
defaultMachine: (finished: waiting for logrotate.service: Deactivated successfully to appear on console, in 0.47 seconds)
defaultMachine: must succeed: [ -e /var/log/wtmp.1 ]
defaultMachine # [   14.201525] systemd[1]: Finished Logrotate Service.
defaultMachine # [   14.206463] systemd[1]: fstrim.service: Deactivated successfully.
defaultMachine # [   14.214162] systemd[1]: Finished Discard unused blocks on filesystems from /etc/fstab.
defaultMachine # [   14.218409] systemd[1]: Finished Permit User Sessions.
defaultMachine # [   14.242320] systemd[1]: Started Getty on tty1.
defaultMachine # [   14.244480] systemd[1]: Reached target Login Prompts.
defaultMachine: output: 
!!! Test "whether logrotate works" failed with error: "command `[ -e /var/log/wtmp.1 ]` failed (exit code 1)"
!!! Traceback (most recent call last):
!!!   File "<string>", line 17, in <module>
!!!     defaultMachine.succeed(
!!! 
!!! RequestedAssertionFailed: command `[ -e /var/log/wtmp.1 ]` failed (exit code 1)
```
### Additional context

hydra apparently can reproduce this reliably:
- 331800de5053fcebacf6813adb5db9c9dca22a0c passed
- 72668fd8a2fbedaea506c56fcb7456125b461018 failed (2990 commits later)
- 9ae611a455b90cf061d8f332b977e387bda8e1ca passed again (2907 coimmits later)
- 459bc06669f89377fa90c9f7abe8879c03e29e34 and everything after it failed (5019 commits later)

I've tried to build locally on 459bc06669f89377fa90c9f7abe8879c03e29e34 and the test passes just fine (ran the test driver 3 times)

There's obviously nothing about logrotate in between any of these commits; there are some changes about qemu so it might be a virtualization change or kernel update perhaps (but they're all 6.18 based, and would stable kernels break, unbreak and break again so quickly?...)
Since I can't repro it could also be hardware change, but the release-26.05 channel builds this fine, so it's unlikely unless hardware is dedicated to unstable and I don't know how to check.

Anyway, I don't know how to debug this further as I can't reproduce.
From logs, logrotate _did_ run successfully after date change, and the test properly waits for logrotate to finish, so as far as I can see it should be fine.. But wtmp obviously wasn't rotated so there must be something.

Thanks to anyone willing to help...

### System metadata

N/A

### Notify maintainers

_No response_

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540342
