From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] [26.05] goshs: 2.0.8 -> 2.1.5, fix security issues
Date: Fri, 31 Jul 2026 18:22:39 +0000
Message-ID: <547861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547861
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports the `goshs` 2.1.5 security update and dependency fix from [#548555](https://redirect.github.com/NixOS/nixpkgs/pull/548555) to `release-26.05`, updating 2.0.8 to 2.1.5. The release fixes all eight published `goshs` advisories that list 2.1.5 as patched. The additional local patch updates `github.com/yuin/goldmark` to 1.7.17, fixing reachable CVE-2026-5160.

The version-update cherry-pick also resolves the upstream repository move from `patrickhener` to `goshs-labs`, which master received in an intervening treewide redirect commit. The resulting `goshs` package files match the merged master PR exactly.

Existing SFTP setups need `-ftp -ftp-sftp`; the port and key options now use the `-ftp-*` names, and the default port is 2121 instead of 2022.

A current `govulncheck` symbol scan reports no reachable vulnerabilities. The enabled upstream suite and targeted HTTP, WebDAV, FTP, and SFTP security regression tests pass.

Addresses #547000
Addresses #547003

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/547861
base-commit: 2aba6c2223942aaf939684d269d258e72c740298
