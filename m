From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] buck2: Refactor to be dynamic, clean-up
Date: Thu, 28 Aug 2025 18:17:14 +0000
Message-ID: <437985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437985
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Was playing with Buck2 last night and cleaned up the derivation a bit

1. Clean-up derivation
   - Remove unused inputs
   - Remove redundant throws (platform attr already gates the suffix attrset)
   - Inline fetchurl invocations, no need for them to be above
   - remove names from fetchurl FODs, they are not semantically relevant
   - Add generic unpackCmd
   - Add strictDeps
   - remove `doCheck`, there are not checks
   - Remove `dontConfigure`, there's no makefile so it's just skipped
   - Remove `dontStrip`, there's no reason not to
   - Remove buildPhase, install already enables `+x`
   - Remove checkPhase
   - Make installPhase just `install -D`
   - Gate postInstall behind emulator availability
   - Add versionCheckHook to replace former checkPhase
   - Remove testers.testVersion as it was redundant with the checkPhase/installCheck
   - rec -> finalAttrs
   - Clean up bash script
   - Add sourceProvenance meta attr
 2. Change from static musl build to dynamic glibc build
This allows nixpkgs to update for security patches in the dependencies (glibc and libm mainly). Uses autoPatchelf to patch the deps.
3. Bash -> Nushell for update script
   - Easier to modify and understand
   - Refactor manifest so that the platform just needs to be indexed once and not every attrset access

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/437985
base-commit: c8e6da646aaebb1e788416592acc246a7d97a573
