From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] blesh: 0.4.0-devel3-unstable-2026-09-08 -> 0.4.0-devel3-unstable-2026-10-31 and fix no-op tests
Date: Wed, 11 Nov 2026 04:37:01 +0000
Message-ID: <586552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586552
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This takes over #580988, which was closed because the new revision added the failing test cases from akinomyoga/ble.sh#738. Upstream fixed them on 2026-10-31, and this updates to that revision.

While checking #580988, I found that the tests never actually run in a sandboxed build, on Linux or Darwin. Without `ps`, ble.sh refuses to load, and `make check` still exits 0.
```
ble.sh: insane environment: The command(s), `ps', are not found. Check your environment variable PATH. If these commands are not available in your system, please install them.
ble.sh: failed to adjust the environment. canceling the load of ble.sh.
```
This adds what the tests need.

- `procps`, so that ble.sh loads
- `less`, because the `ble/util/get-pager` test expects it in `PATH`
- `glibcLocalesUtf8` on Linux, and set `LANG=en_US.UTF-8` on both platforms because the tests hard-code `LC_ALL=en_US.utf8`

The maintainers are also sorted alphabetically.

### Verification

Built with the sandbox enabled on both platforms, and all test sections passed.
End-to-End tested on x86_64-linux.

## AI disclosure

Claude Code with Opus 5.5 medium (Anthropic) summarized the build logs and pointed out what to look at, and drafted this description. I made the package changes myself and edited the description.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/586552
base-commit: 7990b0f95cfe9f173bf26bff6281fb2973fb5ad7
