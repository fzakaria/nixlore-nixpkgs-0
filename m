From: "pwetzel" <pwetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mwprocapture: 1.3.0.4418 -> 1.3.0.4458
Date: Fri, 09 Oct 2026 14:38:53 +0000
Message-ID: <572148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572148
X-GitHub-Login: pwetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated vendor driver for compatibility with later Linux kernels. Later kernel compatibility is the only published change.

Vendor change log (we skipped 4429 on NixOS):
V1.3.0.4458 - Fix the compatibility issue of the kernel driver for RHEL9.8/9.9/10/10.1.
V1.3.0.4429 - Fix the issue that driver installation on a Linux kernel system (6.16 or 6.18) may fail.

## Things done

I've tested build against `pkgs.linuxPackages_6_18`, tested build and function with `pkgs.linuxPackages_latest` with a Pro Capture HDMI card.

Build spams a lot of lines like this
```
ProCapture.o: warning: objtool: hdmi_feops+0x150: data relocation to !ENDBR: hdmi_OnStopScan+0x0
```
but this also happens with the existing driver when built on `master`. Function seems unaffected. I found a [gcc bug](https://gcc.gnu.org/bugzilla/show_bug.cgi?id=116174) that caused warnings like this back in 2024 but nothing more recent. Whatever is going on there is above my pay grade.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572148
base-commit: 27465c28fe9a9e2d146a201d1bbe4a112f7d7451
