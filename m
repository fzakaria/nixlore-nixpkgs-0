From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Remove use of `texlive.combine` in preparation for deprecation
Date: Tue, 17 Mar 2026 14:03:59 +0000
Message-ID: <500729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500729
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed on [NixOS discourse](https://discourse.nixos.org/t/how-and-when-to-deprecate-texlive-combine-looking-for-tex-live-reviewers/76121) there are plans to deprecate `texlive.combine`.
In preparation for that, this removes the use of `texlive.combine` and `texlive.combined`in all packages.

The biggest change is to `auto-multiple-choice`, which didn't properly work with the new `texlive.withPackages`.
I verified that I could build a LaTeX document using `\usepackage{automultiplechoice}` with `(texliveFull.withPackages (_: [auto-multiple-choice.tex]))` as now suggested in the description.
Maybe @thblt (as the maintainer) and @xworld21 (being more experienced with TeXLive packaging) should have a look at my changes here.

The current last use of `texlive.combine` is in `texFunctions.runLaTeX`, which currently seems to be broken, so we might want to consider deprecating it instead. (I haven't figured out how to unbreak it so far.)

## Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/500729
base-commit: af90506ab0acf18cfd6449225c32c096138cba52
