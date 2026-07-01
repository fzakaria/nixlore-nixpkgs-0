From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cockpit: deal with data races in tests
Date: Wed, 01 Jul 2026 18:34:07 +0000
Message-ID: <537531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537531
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Harden `nixosTests.cockpit` against flaky timing seen with Cockpit 364 (e.g. on #532225, now merged).

The package still works; the selenium/NixOS test was racing on:
- login (JS `.value` vs real input events)
- limited-access banner / overview iframe init
- hello-plugin spawn still on `Loading...`
- `wait_for_open_port` before cockpit-ws answers HTTPS

Changes: `send_keys` for login, `WebDriverWait` for title/banner/plugin output, and `wait_until_succeeds(curl …)` before the selenium step.

Verified with `nixosTests.cockpit.driverInteractive` (`--no-interactive`) on x86_64-linux.

Cherry-picked from `6be8ad17d4a551f1a9b2784895b8a82e41b3c8f2`.

**AI disclosure:** Non-trivial assistance from Grok (xAI) for debugging and drafting the test hardening; commit includes `Assisted-by:` trailer. Human (lucasew) reviewed and is accountable.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/537531
base-commit: bf6fdb7e3a483b2c013fcaa529796095ad70c206
