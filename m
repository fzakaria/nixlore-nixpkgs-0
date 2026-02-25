From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] shutdown: stop manually saving hwclock
Date: Wed, 25 Feb 2026 21:53:41 +0000
Message-ID: <494162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494162
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nowadays, the RTC is fully managed by systemd and the kernel.

In userspace, timedated is enabled by default and the clock can be adjusted with timedatectl. Further, NixOS enables timesyncd by default, so the clock should be synced to NTP as long as the system is connected to the internet.

Since early 2013 (Linux 3.9), CONFIG_RTC_SYSTOHC is available and on by default. [1] When userspace reports that NTP is synced, this causes the kernel to periodically update the RTC. It therefore makes no sense to keep this service enabled when using NTP.
The kernel has seemingly loaded the time from the RTC at bootup for a very long time. [2] Manual `hwclock --hctosys` was removed in #165684.

This all seem to make manual RTC fiddling redundant. My Arch systems don't do it and they've never had any trouble keeping the time.

The only remaining raison d'être for this service is offline drift compensation as documented in hwclock(8). [3]
This isn't implemented in NixOS, and the (unmaintained) tool [4] for this isn't even packaged. I don't think anyone is relying on this functionality, and it doesn't seem right to only implement it partially rather than within a more complete module.

One thing this service actually implemented, rather shakily, is time.hardwareClockInLocalTime. This can more reliably be achieved by creating /etc/adjtime directly.

[1]: https://github.com/torvalds/linux/commit/023f333a99cee9b5cd3268ff87298eb01a31f78e
[2]: https://github.com/torvalds/linux/commit/0c86edc0d4970649f39748c4ce4f2895f728468f
[3]: https://man.archlinux.org/man/hwclock.8#Keeping_Time_without_External_Synchronization
[4]: https://github.com/rogers0/adjtimex

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/494162
base-commit: ee6b9bccaa8e876a20c4467d11dbb861e71daac0
