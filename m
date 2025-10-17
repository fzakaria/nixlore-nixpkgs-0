From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] emacsPackages: don't set `preBuild` or `patches` to null
Date: Fri, 17 Oct 2025 10:49:39 +0000
Message-ID: <452898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452898
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Under some circumstances, some MELPA packages had their `preBuild` or `patches` attributes set to `null`. This does not seem to break their build, but it makes using `overrideAttrs` less convenient: the usual pattern of appending to `previousAttrs.preBuild or ""` does not work if `preBuild` is set but null.

This is the minimal fix: default these to `""` or `[]` instead. While I'm there, fix what looks like a copy/paste error in `bpr` (which will set `patches` to the `previousAttrs` attrset under some circumstances).

Instead of `if`/`else`, I think we could probably use `optionalAttrs`, along the lines of:
```nix
  dap-mode = super.dap-mode.overrideAttrs (
    finalAttrs: previousAttrs:
      lib.optionalAttrs (lib.versionOlder finalAttrs.version "20250131.1624") {
        preBuild = ''
          rm --verbose dapui.el
        ''
        + previousAttrs.preBuild or "";
    }
  );
```
I haven't tried that approach: please let me know if that looks better and I'll confirm it works and add a commit.

## Things done

Built the modified packages using
```
nix-repl> :b legacyPackages.x86_64-linux.emacs.pkgs.withPackages (epkgs: [epkgs.alectryon epkgs.codesearch epkgs.dap-mode epkgs.frontside-javascript epkgs.kanagawa-themes epkgs.org-noter epkgs.org-projectile epkgs.bpr ])
```
and confirmed the resulting Emacs started, but I don't know how to meaningfully test the Emacs packages themselves, sorry...

I *think* I applied everything in CONTRIBUTING.md that is relevant but might've missed something, I'm new here :)

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/452898
base-commit: 1b75f7a45b2fd3c3f22c5e4aded7e8f7edf60d59
