From: "xmnlz" <xmnlz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] anytype: retry bun install on flaky tarball downloads
Date: Thu, 06 Aug 2026 11:57:10 +0000
Message-ID: <549854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549854
X-GitHub-Login: xmnlz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bun install` in the `node_modules` FOD dies the first time a tarball download
  hiccups, and it never asks for that tarball again:

      error: Fail extracting tarball for "@esbuild/android-x64"

  We pass `--os="*" --cpu="*"` so one `outputHash` works on every platform, which
  drags in around 90 prebuilt binaries and a 2.2 GiB tree. That is a lot of large
  downloads, and one of them going wrong is enough to fail the build. It is flaky,
  not reproducible, the same drv builds fine on the next try.

  Upstream knows: oven-sh/bun#34827 (a body cut short is never retried) and
  oven-sh/bun#34861 (fixed in main, not in any release, we ship 1.3.13).

  So just retry three times. `node_modules` gets wiped in between so a half written
  package cannot end up in the output, and the download cache is shared across
  attempts, so a retry only refetches what failed.

Fixes #549831

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/549854
base-commit: 6373fb4ca63380399001fef997872be4082f42d2
