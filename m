From: "shahzadp" <shahzadp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nut: backport two-stage background() split for USB drivers (fix 90s stop hang)
Date: Wed, 18 Nov 2026 19:56:24 +0000
Message-ID: <590050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590050
X-GitHub-Login: shahzadp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #588690.

Backports the merged upstream fix for USB drivers hanging on
`systemctl stop upsdrv`: networkupstools/nut PR #3437, commit
`f8962ee331074f959b699b08a118e012e1c8cc43` (milestone 2.8.6, unreleased;
nut 2.8.5, currently in nixpkgs, does not contain it).

The driver forked when backgrounding, but libusb created its handling
thread before the fork. Threads do not survive `fork()`, so the daemon's
`libusb_exit()` blocked joining a thread that never existed there and the
unit hung for the full stop timeout before SIGKILL. The fix splits
`background()` into `background_fork()` + `background_child()`, moves the
fork before `upsdrv_initups()` (where libusb enumerates the device and
creates its thread), and has the parent wait on a pipe for the child to
signal successful init.

`split-background-two-stages.patch` is the verbatim upstream commit's
`.patch` file, applied with `patch -p1` (±2 lines against 2.8.5) — the same
way the package carries `./CVE-2026-54161.patch`.

## Verification

- `nix build .#nut` from the master-tip tree succeeds; `usbhid-ups -h` runs.
- Patch application verified with `patch -p1 --dry-run` against a pristine
  nut 2.8.5 tree (common/common.c at -2 lines; main.c hunks at
  2186/2994/3218; common.h exact).
- Not tested against a real UPS — I don't have one. The hang and the fix
  were originally reproduced and validated by upstream and the reporter;
  if you have a `usbhid-ups`, `time systemctl stop upsdrv` should now
  return promptly.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. (`usbhid-ups -h`, `upsdrvctl -h`)
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests]. (No test exists for power.ups; only apcupsd.)
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

Assisted-by: OpenCode (Inkling 2 Small Free) — summary drafted with assistance, reviewed by @shahzadp.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590050
base-commit: ae2985c1ad0927b77cd07e9c9eb45b17453c0119
