From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux/common-config: enable EROFS per-CPU workers and page cache share
Date: Sat, 21 Nov 2026 04:38:32 +0000
Message-ID: <591151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591151
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enables two EROFS options in the default kernel config:

- `EROFS_FS_PCPU_KTHREAD` (6.3+): asynchronous decompression runs on per-CPU kernel threads. `EROFS_FS_PCPU_KTHREAD_HIPRI` keeps its upstream default of `y`, so the threads run at real-time priority.
- `EROFS_FS_PAGE_CACHE_SHARE` (7.0+): files with identical content can share one copy in the page cache across EROFS mounts. It only takes effect for images built with content fingerprints and mounted with `-o inode_share,domain_id=<id>`.

Systems that don't use EROFS are unaffected. EROFS users such as `system.etc.overlay` and EROFS store images get the per-CPU workers, and can opt into page cache sharing.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- [x] Built `kernel.configfile` with no unused or mismatched options for `linuxPackages_{6_1,6_6,6_12,6_18,7_3,latest,testing,zen,xanmod_latest,xanmod_stable}` on x86_64-linux and `pkgsCross.aarch64-multiplatform.linuxPackages_{6_1,6_6,6_12,6_18,7_3,testing}`.
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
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
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591151
base-commit: df67eefca15c2b0d6abc1d2066b941ca6aae2489
