From: "moeleak" <moeleak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ltrace: vendor GCC 15 and GCC 16 test fixes
Date: Sat, 03 Oct 2026 13:26:26 +0000
Message-ID: <569799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569799
X-GitHub-Login: moeleak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #569695

This PR covers two changes:

1. **Vendor the existing GCC 15 trace-clone test fix** from [upstream MR !28](https://gitlab.com/cespedes/ltrace/-/merge_requests/28). Replace the remote `fetchurl` reference with `trace-clone-gcc15.patch`, preserving the upstream patch contents and linking to the MR in `package.nix`.
2. **Add and vendor the GCC 16 demangle test fix** from [upstream MR !112](https://gitlab.com/cespedes/ltrace/-/merge_requests/112) as `demangle-gcc16.patch`. GCC 16 defaults to C++20, so the `volatile`-qualified return type in the demangle test emits a `-Wvolatile` warning. DejaGnu treats compiler output as a compile failure, causing the check phase to fail. The upstream patch removes the qualifier from the test's definition and declaration; the mangled symbol and the behavior being tested are unchanged.

Both patches come from open upstream merge requests. Vendoring them avoids relying on commits that may be garbage-collected after a rebase, force-push, or squash. Both local patch files are byte-for-byte identical to the upstream patches.

Validation: `nix-build -A ltrace --no-out-link` on `x86_64-linux` with both vendored patches succeeded: 244 expected passes, 0 unexpected failures, and 1 unsupported test.

Original build failure: https://hydra.nixos.org/build/347155220

The changes and this description were prepared with the assistance of Claude Code (Claude Opus 5.5) and OpenAI Codex.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/569799
base-commit: 9adf22f23c377fa740fa1a643ea3e368cb085b9c
