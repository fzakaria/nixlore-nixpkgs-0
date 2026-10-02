From: "curoky" <curoky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] catatonit: fix cross install check
Date: Fri, 02 Oct 2026 05:49:37 +0000
Message-ID: <569308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569308
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The install check calls an unprefixed `readelf`. Native stdenvs provide that
name, but cross stdenvs only provide the target-prefixed tool. As a result,
`pkgsCross.musl64.pkgsStatic.catatonit` fails with:

```text
readelf: command not found
```

Use `stdenv.cc.targetPrefix` so the existing static linkage check uses the
appropriate tool in both native and cross builds without adding another
binutils dependency.

Tested on x86_64-linux:

- Reproduced the original musl cross-build failure.
- Built `pkgsCross.musl64.pkgsStatic.catatonit` after the change.
- Confirmed that its install check runs successfully.
- Confirmed that the resulting binary is statically linked and runs.
- Cross-built `pkgsCross.aarch64-multiplatform-musl.pkgsStatic.catatonit`.
  Its install check is skipped because the x86_64 build platform cannot
  execute the aarch64 target.
- Ran `nixpkgs-review rev HEAD`; no native packages were rebuilt because
  `stdenv.cc.targetPrefix` is empty for native builds.

Automation disclosure: This PR summary was prepared with TraeCode (GPT-5).
I manually reviewed and understand the change and its test results.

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

[NixOS tests]: https://nixos.org/nixos/unstable/index.html#sec-nixos-tests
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
GitHub: https://github.com/NixOS/nixpkgs/pull/569308
base-commit: 55ce8b46882d97694fccf0c326224d97ccaa6f43
