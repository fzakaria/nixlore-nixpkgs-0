From: "Triforcey" <Triforcey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] swift: strip -mtls-dialect=gnu2 from clang wrapper
Date: Wed, 15 Jul 2026 19:10:54 +0000
Message-ID: <542332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542332
X-GitHub-Login: Triforcey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Swift bundles its own Clang 16, which does not support the -mtls-dialect=gnu2 flag (added in Clang 19.1). The cc-wrapper adds this flag based on the *system* Clang version, not Swift's bundled Clang, causing build failures:

  clang-16-unwrapped: error: unknown argument: '-mtls-dialect=gnu2'

Strip the flag in the existing clangForWrappers extraBuildCommands block, following the same pattern as the existing -resource-dir strip.

Fixes: https://github.com/NixOS/nixpkgs/issues/540320

Assisted-by: OpenClaw (friendli/zai-org/GLM-5.2)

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

Note:

> Instead of stripping the flag in the swift module, cc-wrapper could expose a function argument to handle this — e.g. a disableTLSDialect flag or a cc-version override that controls which flags get injected. My initial approach was to handle it in the swift module since it's overriding the cc-wrapper, so the override seemed responsible for the flag mismatch. Open to feedback on which approach is preferred here.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/542332
base-commit: 0e97ca5a534b7fa992e7bed28d2c66c3daeafb22
