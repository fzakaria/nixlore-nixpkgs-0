From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] texlivePackages.tex4ht: build tex4ht.jar
Date: Sun, 10 May 2026 11:25:16 +0000
Message-ID: <518659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518659
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to #516092, this builds tex4ht.jar. It's a bit rushed, but I think it establishes a reasonable pattern for building the other JAR files. tex4ht.jar is a bit urgent because it's in texliveSmall, so there are packages depending on it.

TeX Live will probably make it easier to build tex4ht.jar soon by providing the Java sources somewhere. At the moment, *some* of the Java files are in the TeX Live source tarball, but not all of them! I also plan to submit a fix for the tex4ht Makefile upstream.

PS: I can't work on this next week, so if you feel like tweaking it before the 26.05 branch off, feel free to copy my commit in a new PR and work there.

PPS: we don't have *any* tests that exercise the Java portions of tex4ht. For the moment, just inspect that tex4ht.jar contains the same files as tex4ht.jar from TeX Live, except for the file xtpipes/bin/xtpipes.jar (which is an accident of the build system). If you really want to see Java at work, try `htlatex test "xhtml,5,mathml" "" "-cxhtmml"` on a file containing a formula.

## Things done
- Built on platform:
  - [] x86_64-linux
  - [ ] aarch64-linux
  - [X] x86_64-darwin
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
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/518659
base-commit: af7b1b25f6310aef341fd78c616c06919f0398a2
