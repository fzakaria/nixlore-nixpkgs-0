From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] swift: forward cc-wrapper hardening flags to Clang imports
Date: Thu, 24 Sep 2026 20:21:40 +0000
Message-ID: <566624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566624
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Swift uses C code while compiling some programs. On Darwin, its compiler wrapper was reading an old list of security flags, so C imports could miss stack protection and `_FORTIFY_SOURCE`. This can leave a build with fewer protections than the package expects. This follows the concern raised in #340586.

This change forwards the flags from the lists the wrapper now uses. A small Swift program that imports C code failed the protection check before the change. With the change, it compiled, linked, and ran with both protections present.

I built Swift 5.10.1 on aarch64 Darwin with `nixpkgs-review` and ran the probe. Shell syntax and whitespace checks passed. Nixpkgs already marks the C++ interop test broken on this platform, so that test was skipped.

OpenAI Codex (GPT-6) helped investigate, test, and write this PR. The contributor reviewed the change.

## Evidence

The [wrapper diff](https://github.com/NixOS/nixpkgs/pull/566624/files) replaces the obsolete `hardeningCFlags` list with the current before and after lists. A native Darwin Swift program imported a C header that rejects compilation unless `_FORTIFY_SOURCE` and stack protection are present. The unpatched wrapper failed that probe. The patched wrapper compiled, linked, and ran it. This checks flag forwarding, not a demonstrated exploit. The broader C++ interop package test is already marked broken and was skipped.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`. The built `swift` runs, and the native hardening probe typechecked, linked, and ran.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. The contributor reviewed the final diff; AI use is disclosed above and in the commit trailer.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/566624
base-commit: af281f96cee7512b4e89748c86881d8dcaeb64ea
