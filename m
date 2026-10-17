From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] binutils: add patch for CVE-2026-6846
Date: Sat, 17 Oct 2026 19:10:18 +0000
Message-ID: <575360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575360
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Target branch: `staging` (mass rebuild, `binutils` is part of stdenv).

This change adds the upstream fix for CVE-2026-6846 to `binutils` 2.46 as an in-tree patch. `binutils` is part of stdenv bootstrap, thus it cannot use `fetchpatch`.

- Bug: https://sourceware.org/bugzilla/show_bug.cgi?id=34049
- Fix: https://sourceware.org/git/?p=binutils-gdb.git;a=commit;h=7a089e0302382f4d4e077941156e1eaa68d01393 (`bfd/xcofflink.c`)

The upstream release 2.47 contains the fix. The open PR #529927 updates to 2.46.1, which does not seem to contain the fix (I did not fully verify this). Remove the patch when the package updates to 2.47 or later.

Verification: staging is not in the binary cache, thus I built `binutils-unwrapped` with the patched package files on a `master` base (5f02ea8e996e) through `callPackage`. The package files are the same on `staging` and on that base. The patch applies cleanly to the 2.46 source.

I built only on x86_64-linux, from a `master` base. I did not run `nixpkgs-review` or the NixOS tests.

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

Claude (an LLM) found the upstream fix commits and wrote the change and this description. The submitter examined and approved the change before this PR was opened.

Assisted-by: Claude:claude-opus-5-5

https://claude.ai/code/session_017suXJrdCohj4k1zNZaRkEg

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575360
base-commit: 77543b70184aae72c49dbdef0e7f4e718cd65060
