From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs: fix build for Emacs 30 withNS on darwin
Date: Sun, 07 Jun 2026 23:37:26 +0000
Message-ID: <529324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529324
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#529355 has a better fix, this PR is more for context

---

In 04b2b5057bc33fa78cfc19a7fb414d84a622384d (#528448), we changed emacs.src from release tarballs to git source, which made Emacs 30 withNS on darwin fail to build due to an upstream Emacs bug#79879[1]. This patch backports upstream fix[2] (actually, I think it is more of a workaround) to Emacs 30 on darwin to make it build again.

Some details about the bug:

Emacs 30 configure.ac adds "--std=c99" to compile Objective-C files if the compiler by default does not support C99.  New autoconf, such as 2.73, defaults[3] to C23.  As a result, Objective-C files are compiled with flags like this "clang --std=gnu23 ... --std=c99 nsfns.m", which can be seen by passing "V=1" to `make`.  So the build fails.

I think the upstream fix[2] is more of a workaround because when they check if the compiler by default supports C99, they are checking against `gcc` instead of `clang` which is actually used to build Objective-C files.  I have verified that `clang` by default supports C99 so if they are checking correctly against `clang`, Emacs 30 withNS can be built on darwin without any patch.  I created #529355 to fix the mischeck.

[1]: https://debbugs.gnu.org/cgi/bugreport.cgi?bug=79879
[2]: https://cgit.git.savannah.gnu.org/cgit/emacs.git/commit/?id=85f2bf2bc7ba0a6557e992601658530f562e00d2
[3]: https://lists.gnu.org/archive/html/autoconf/2026-03/msg00060.html

---

The build failure was investigated by @marienz, @panchoh and me.  @marienz has many interesting findings, such as autoconf-2.73 defaulting to C23 and the link to upstream fix[2].

Review tip: hide whitespace https://github.com/NixOS/nixpkgs/pull/529324/changes?w=1

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [X] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/529324
base-commit: a84a63083192ce31f8bfddb31ed5d6067988fbdf
