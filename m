From: "northbymidwest" <northbymidwest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ktx-tools: fix build with GCC 16
Date: Thu, 01 Oct 2026 03:53:12 +0000
Message-ID: <568874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568874
X-GitHub-Login: northbymidwest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 16 (now the default on master) defaults to `gnu++20`. ktx-tools 4.4.2 does not set a C++ standard, and its fmt usage fails to compile under C++20:
```
tools/ktx/command.h:122:19: error: call to consteval function 'fmt::v11::fstring<...>' is not a constant expression
```
This pins `CMAKE_CXX_STANDARD=17` until 5.0.0 (currently rc2) is released, which builds fine with GCC 16. Upstream issue: KhronosGroup/KTX-Software#1172

On aarch64-linux, confirmed the unpatched build fails and the patched build succeeds; `ktx` and `toktx` run, and the only reverse dependency, `gpupad`, builds.

AI disclosure: the diagnosis, change, and testing were done with Claude Code (Claude Opus 5.5), and I reviewed the change. The commit carries an `Assisted-by` trailer.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/568874
base-commit: c59305bab2065cfecc4944690d9eedbb56f3a9fa
