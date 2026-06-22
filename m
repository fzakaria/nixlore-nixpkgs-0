From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opendataloader-pdf: 2.2.1 -> 2.4.7
Date: Mon, 22 Jun 2026 10:23:49 +0000
Message-ID: <534204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534204
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps `opendataloader-pdf` from 2.2.1 to 2.4.7, and switches the derivation from `rec` to the `finalAttrs` pattern.

Extracted from #527061, where `nixpkgs-review` flagged `opendataloader-pdf` as failing to build. The failure is unrelated to that PR. 2.2.1 resolves its verapdf dependency through the version range `[1.31.0,1.32.0-RC)` against verapdf's rolling `vera-dev` repository, so the build is not reproducible. A newer verapdf dev build changed the text-chunk geometry and broke `TableBorderProcessorTest` (`expected "t" but was "st"`), failing the `fetchedMavenDeps` build.

Upstream fixed this by pinning verapdf to a fixed version (`1.31.65` as of 2.4.7), so bumping to 2.4.7 makes the dependency set deterministic and the build pass again.

Changelog: https://github.com/opendataloader-project/opendataloader-pdf/blob/v2.4.7/CHANGELOG.md

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/534204
base-commit: 4cdf3812ce817bc54648def587b2de2a806d115e
