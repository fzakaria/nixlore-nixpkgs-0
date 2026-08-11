From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/test-driver: honor retry deadlines and propagate OCR timeouts
Date: Tue, 11 Aug 2026 00:52:37 +0000
Message-ID: <551321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551321
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closes: #302965

`wait_for_text` can exceed its requested timeout without bound when Tesseract takes a pathological amount of time to process one of the screenshot variants. Its timeout was checked only between OCR attempts, so it could not interrupt a blocked subprocess or future wait. The ofborg run linked from #302965 spent 3546.32 seconds in `wait_for_text` before eventually succeeding.

This change starts a shared deadline before screenshot capture, then passes the remaining wait_for_text budget to preprocessing, Tesseract subprocesses and OCR future waits. The raw, positive, and negative variants share one deadline, so work performed by one stage reduces the time available to later stages.

When a variant times out, it contributes an empty string instead of failing the entire OCR attempt. This preserves useful output from variants that completed successfully. Pending futures are cancelled and workers are joined before the screenshot temporary directory is removed.

The underlying `retry` helper now:

- passes the remaining timeout to its predicate
- starts no new predicate call after the deadline
- makes no attempt when the timeout is zero or negative
- treats an explicit `timeout=None` as unbounded

Its in-tree callers, test-script type stub, and 26.11 release notes have been updated accordingly. Public screen-text timeouts follow the `Duration | None` conventions introduced by #542374.

Timeout enforcement remains cooperative for arbitrary synchronous predicates. An attempt started before the deadline may finish afterward and a successful result from that attempt is accepted. The known blocking OCR operations receive the remaining budget and are bounded.

## Reproduction

screenshot
https://github.com/user-attachments/assets/f10d78f4-4079-4cdd-9ae3-82efc1557766

A real 1024x768 screenshot produces a 4267x3200 negative variant on which both tesseract 4.1.3 and 5.5.2 remain CPU-bound for more than 120 seconds.

With this change, running the OCR helper with a 20-second timeout completed in 20.037 seconds. The three variants returned text lengths of `[272, 231, 0]`: the raw and positive variants succeeded, while the pathological negative variant timed out cleanly.

This change bounds the problematic OCR work. It does not alter preprocessing, image dimensions, page segmentation mode or the tesseract version.

## Verification
```bash
# new driver tests and the package
nix build --no-link .#nixos-test-driver
nix build --no-link \
  .#nixosTests.nixos-test-driver.retry \
  .#nixosTests.nixos-test-driver.ocr

# the only touched test whose control flow changed
nix build --no-link .#nixosTests.lomiri.desktop-basics

# type check and lint of every other updated test script
nix build --no-link \
  .#nixosTests.atop.defaults.driver \
  .#nixosTests.atop.everything.driver \
  .#nixosTests.atop.atopgpu.driver \
  .#nixosTests.atop.netatop.driver \
  .#nixosTests.custom-ca.firefox.driver \
  .#nixosTests.lomiri-music-app.driver \
  .#nixosTests.shadps4.driver \
  .#nixosTests.sway.driver \
  .#nixosTests.swayfx.driver \
  .#nixosTests.sx.driver \
  .#nixosTests.terminal-emulators.alacritty.driver
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/551321
base-commit: 0a26c91f115f477d3d9e423c88b787956180acc0
