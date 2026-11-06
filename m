From: "mnixry" <mnixry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] powertop-macos: 1.3.7 -> 1.4.4, build from source
Date: Fri, 06 Nov 2026 04:09:55 +0000
Message-ID: <583860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583860
X-GitHub-Login: mnixry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/kDolphin/PowerTop/releases/tag/v1.4.4
Diff: https://github.com/kDolphin/PowerTop/compare/v1.3.7...v1.4.4

Also switches the package from the prebuilt release zip to a source build:

- Upstream's `build.sh` is a single `swiftc` call, reproduced here with the Swift 6.3.3 toolchain in Nixpkgs. The only macro used is `@Observable`, whose plugin ships with the toolchain. The asset catalog is compiled with `actool`, and the bundle is still signed with `rcodesign`.
- `swiftc` defaults to the build host's macOS major version ([26.11 release notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2611.section.md)), so the target is passed as `stdenv.hostPlatform.swift.triple`. The binary has `minos 14.0`, matching upstream's `LSMinimumSystemVersion`. I didn't use `-Xlinker -platform_version`: it only rewrites the load command, and the compiler still folds `#available` checks against the host version.
- The runtime closure is only `bash`, for the wrapper. The app links against system frameworks and `/usr/lib/swift`.
- Tested with upstream's `--smoke-launch` check, which passes. `passthru.updateScript` updates the package correctly (tested 1.4.2 -> 1.4.4).

Changes, commit messages and this description were drafted with Claude Code (Claude Opus 5.5). See the `Assisted-by:` trailers on the commits.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583860
base-commit: 10233e94d5eea3ba0565405ea8589bbbd4d4036d
