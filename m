From: "arcayr" <arcayr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] apacheHttpd: patch to mitigate CVE-2026-49975
Date: Thu, 04 Jun 2026 11:09:12 +0000
Message-ID: <527919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527919
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hotpatch of 2.4.67 to mitigate [cve-2026-49975](https://www.cve.org/CVERecord?id=CVE-2026-49975). i would've preferred to wait until 2.4.68 dropped, but it doesn't look like that's coming as quickly as i'd hoped, and there's [a working poc](github.com/califio/publications/tree/main/MADBugs/http2-bomb/httpd) for exploiting that vuln.

this uses patches from debian sid which patch the vulnerability directly instead of taking the wider patchset from upstream. the blast radius seemed much smaller.

debian's `2.4.67-1` is a debian-specific patch, these are from `2.4.67-2`.

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --package apacheHttpd`
Commit: `e9b49720a2281d81efbc986eee4816e71a74cec2`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- apacheHttpd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- apacheHttpd

---
GitHub: https://github.com/NixOS/nixpkgs/pull/527919
base-commit: 28a1a36c12a8bacc082889cdc197decd077348a4
