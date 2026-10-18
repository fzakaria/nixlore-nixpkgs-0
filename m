From: "EnovaMaker" <EnovaMaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] srelay: 0.4.8 -> 0.4.9, add enovamaker as maintainer
Date: Sun, 18 Oct 2026 23:34:34 +0000
Message-ID: <575793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575793
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `srelay` 0.4.8 -> 0.4.9 and adopts the package, which had no maintainer (no `maintainers` attribute on master).

- Changelog: https://sourceforge.net/p/socks-relay/srelay/ci/a270d45494a64c5c088bdf2daae1f823d2418665/ (tag `v0.4.9`, 2026-05-29, same upstream author). The upstream commit is titled "fix CVE-2024-25398"; NVD describes that CVE as a denial of service via a crafted network payload in srelay 0.4.8p3 (CVSS 3.1 7.5).
- `arm.patch` is dropped: upstream `configure.ac` no longer checks the CPU, so it is not needed.
- `signal-handler.patch` is dropped and the build uses `-std=gnu17` instead: upstream declares its signal handlers with unprototyped function pointers, which the C23 default of recent GCC rejects. This keeps upstream's own SIGTERM handling.
- The `broken` flag on aarch64-linux is unchanged; I did not test aarch64.

Tested on x86_64-linux (Nix on Ubuntu/WSL): `nix-build -A srelay` builds, `srelay -h` prints `srelay 0.4.9 2026/05/29`, a local `--check` rebuild passes, the daemon listens on 127.0.0.1, it relayed a SOCKS5 request to example.com via `curl --socks5-hostname` (HTTP 200), and it exits with status 0 on SIGTERM. I did not test the CVE itself. I did not run nixpkgs-review (a code search of nixpkgs finds nothing else that references srelay).

Disclosure: this description was drafted with LLM assistance (Claude, via Claude Code). The build and run checks above were done locally by me and I'm accountable for the claims in it.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575793
base-commit: c694e56f184fa44ca2a0faf96592da9aee9c080b
