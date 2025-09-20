From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] aspell: Move to by-name, refactor, add withDicts helper
Date: Sat, 20 Sep 2025 19:53:48 +0000
Message-ID: <444755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444755
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

While aspell mostly isn't used much anymore, I do think it's good to just do a bit of janitorial work. And it is in the closure of a decent amount of packages.

1. Move to by-name
2. fetchurl -> fetchzip (so I could debug the patch)
3. Make the clang patch actually apply to the repo so it can live in `patches [ ]`
4. rec -> finalAttrs
5. Remove "mirror" URI cause it is not recommended to be used anymore
6. Add `strictDeps`
7. `configureFlagsArray=(` -> `configureFlags`
8. `runCommand` -> `testers.runCommand`
9. Add `mainProgram`
10. Fill out the licenses more completely
11. Add myself to maintainers
12. Add `bash` to `buildInputs` so that the other executables shebangs get patched (required with `strictDeps`)
13. Add `aspell.withDicts` helper to bring more in-line with `hunspell` and `nuspell`
14. Add passthru test for testing the helper
15. Deprecate `pkgs.aspellwithDicts`
16. Deprecate `searchNixProfiles`
    - Unsure how to do this properly. Luckily since other packages use `aspell.withDicts` aspell won't have to be rebuilt. This removes global state essentially. Could also just remove this commit.
18. Remove uses of `aspellWithDicts` in Nixpkgs

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/444755
base-commit: 30585bb380929394fa6407bfbde08fccc46cfe9b
