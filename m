From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [Backport staging-25.11] libraw: 0.21.4 -> 0.22.1
Date: Mon, 27 Apr 2026 15:10:47 +0000
Message-ID: <514063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514063
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See:

 - https://github.com/NixOS/nixpkgs/pull/473842
 - https://github.com/NixOS/nixpkgs/pull/483482
 - https://github.com/NixOS/nixpkgs/pull/509738

Namely, the last PR had the security label, and an automatic backport was [tried to be made](https://github.com/NixOS/nixpkgs/pull/509738#issuecomment-4301611609).

With the tip of this branch (targeting 25.11 directly, not staging), this was checked using
```
 $ nix-build --attr libraw.tests
```
This addresses:

 - [0.21.5b](https://github.com/LibRaw/LibRaw/blob/e082a6e54497959d758c9fa94c12b0c3bad3c3aa/Changelog.txt#L3-L15)
     - (The CVEs listed are for 0.21.4, not 0.21.5)
 - [0.22.0](https://github.com/LibRaw/LibRaw/blob/b860248a89d9082b8e0a1e202e516f46af9adb29/Changelog.txt#L36-L318)
    - (No listed security fixes)
 - [0.22.1](https://github.com/LibRaw/LibRaw/blob/b860248a89d9082b8e0a1e202e516f46af9adb29/Changelog.txt#L1-L34)
     - CVE-2026-20884
     - CVE-2026-20889
     - CVE-2026-20911
     - CVE-2026-21413
     - CVE-2026-24450
     - CVE-2026-24660

[0.22.1 is also stated to handle](https://seclists.org/oss-sec/2026/q2/102) CVE-2026-5342 and CVE-2026-5318 (duplicate/independent reports).

cc @dotlambda who merged the last upgrade PR, and @PhiliPdB who authored the last upgrade PR.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/514063
base-commit: 2e431ef194f40ffd278aa9c8d8e779d010ee786c
