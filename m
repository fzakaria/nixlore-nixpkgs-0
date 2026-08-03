From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [26.05] siyuan: 3.7.1 -> 3.7.3
Date: Mon, 03 Aug 2026 22:22:07 +0000
Message-ID: <548954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548954
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports #545718 to 26.05, updating `siyuan` from 3.7.1 to 3.7.3.

Version 3.7.2 includes fixes for CVE-2026-65605, CVE-2026-65606, CVE-2026-65607, CVE-2026-66012, CVE-2026-66395, and CVE-2026-66396. Version 3.7.3 contains those fixes and additionally fixes CVE-2026-66394.

Changelog: https://github.com/siyuan-note/siyuan/releases/tag/v3.7.3
Security release: https://github.com/siyuan-note/siyuan/releases/tag/v3.7.2

The upstream `TestSyObjectBase/windows_backslash` subtest is skipped because `filepath.ToSlash` does not convert Windows path separators on the Unix platforms supported by this package. All remaining Go tests run during the kernel build.

This manual backport retains `release-26.05`'s `fetchPnpmDeps` setup with `fetcherVersion = 3` and refreshes its pnpm dependency hash; master uses fetcher version 4.

Addresses #545310

Addresses #546267

Addresses #546673

Addresses #546676

Addresses #546678

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Upstream Go test suite through the `siyuan.kernel` build.
  - [x] Embedded kernel version smoke test.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/548954
base-commit: a7bb645019743570d75466f73ad2cbe399ab6314
