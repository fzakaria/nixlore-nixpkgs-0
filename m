From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] prefetch-npm-deps: fix registry mirror URL joining
Date: Tue, 03 Nov 2026 12:21:58 +0000
Message-ID: <582663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582663
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The registry mirror rewrite added in #447451 replaced only the host and
concatenated paths. A bare-host mirror has path `/`, so requests became
`//<pkg>`; https://registry.npmjs.org tolerates that, while
https://registry.npmmirror.com returns 404. The mirror's scheme and port were
also ignored.

Build the rewritten URL from the mirror URL instead, join paths with exactly one
slash, and copy the request path, query and fragment.

Targeting `staging` because `prefetch-npm-deps` is used by all npm packages.

Verification on x86_64-linux:
- `prefetch-npm-deps`: 11 unit tests pass (5 new).
- `prefetch-npm-deps.passthru.tests.npmRegistryOverrides` builds.
- Real `fetchNpmDeps` runs against both
  https://registry.npmmirror.com (bare host) and
  https://mirrors.huaweicloud.com/repository/npm (path prefix) fetched 32
  concurrent tarballs each without `//`, with the expected hash
  `sha256-7MuddUiFN5x1jGWFkHrdu9EKlnLmNN5wp62lULxtyNw=`. Before the fix, the
  npmmirror run returned 404.

## AI assistance disclosure

AI-assisted: Claude Code (deepseek-flash). The commit has an `Assisted-by:`
trailer. Reviewed by @ryan4yin.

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
  - [x] [Package tests] at `passthru.tests`.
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
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582663
base-commit: f772905275cb62a823e895762bba69458d842555
