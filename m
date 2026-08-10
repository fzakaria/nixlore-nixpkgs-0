From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/36] tcl*: enable strictDeps and structuredAttrs, modernize
Date: Mon, 10 Aug 2026 13:22:14 +0000
Message-ID: <551143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the process of moving towards having `strictDeps` and `structuredAttrs` enabled in all of nixpkgs I encountered a number of tcl-related changes that needed to be made in the process of testing https://github.com/NixOS/nixpkgs/pull/551108 (or rather, an extended version of it that also updates various builders). Low-level changes are mostly caused by `tclPackages.except` (dependency of `dejagnu`) gaining `__structuredAttrs`, and the changes to the tcl interpreter itself (because `tclPacakges.except` sees that).

However, the tcl package set as a whole is rather small and contains many leaf packages, so it seems feasible to update and modernize the whole thing in one go.

I've [tested all packages that use `mkTclDerivation` individually via `nixpkgs-review` - based on master instead of staging](https://github.com/NixOS/nixpkgs/pull/551143#issuecomment-5240886809).

Can we get this merged in one go or should I split this up into individual PRs anyway? The exciting stuff happens from "[tcl.mkTclDerivation: enable strictDeps, fix and clean affected packages](https://github.com/NixOS/nixpkgs/pull/551143/commits/c947aa10e06250c82997f9f19a0990fbc90d04fb)" onward, only pretty simple modernization before that point.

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/551143
base-commit: b169990a6b0c7a6f88d45107e75ee401dbf8bf7e
