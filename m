From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lib.strings: init toShellVar' and toShellVars'
Date: Mon, 29 Jun 2026 14:03:23 +0000
Message-ID: <536670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536670
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request adds a new `lib.strings.toShellVars'` function. This new function is similar to `lib.strings.toShellVars`, but it allows you to easily make every single variable that you are creating exported, read-only or both.

Here’s an example of how you would do things at the moment:
```nix
''
  ${pkgsForTargetPkgs.lib.strings.toShellVars {
    TINOS_PFB = "${pkgsForTargetPkgs.texlivePackages.tinos}/fonts/type1/google/tinos/Tinos.pfb";
    TINOSR_TTF = "${pkgsForTargetPkgs.texlivePackages.tinos}/fonts/truetype/google/tinos/Tinos-Regular.ttf";
    PDF_TEXT_ENC = "${pkgsForTargetPkgs.groff}/share/groff/current/font/devpdf/enc/text.enc";
    PDF_TEXT_MAP = "${pkgsForTargetPkgs.groff}/share/groff/current/font/devpdf/map/text.map";
  }}
  # TODO: Make sure that this matches the above list of names.
  export TINOS_PFB TINOSR_TTF PDF_TEXT_ENC PDF_TEXT_MAP
''
```
[(This example comes from some code that I’ve been working on here).](https://codeberg.org/JasonYundt/flake-for-working-on-man-pages/commit/10b6f0af3507013e4e4fb6efee633ab0c205bcb8)

This pull request allows that example to be simplified to this:
```nix
''
  ${pkgsForTargetPkgs.lib.strings.toShellVars' {
    vars = {
      TINOS_PFB = "${pkgsForTargetPkgs.texlivePackages.tinos}/fonts/type1/google/tinos/Tinos.pfb";
      TINOSR_TTF = "${pkgsForTargetPkgs.texlivePackages.tinos}/fonts/truetype/google/tinos/Tinos-Regular.ttf";
      PDF_TEXT_ENC = "${pkgsForTargetPkgs.groff}/share/groff/current/font/devpdf/enc/text.enc";
      PDF_TEXT_MAP = "${pkgsForTargetPkgs.groff}/share/groff/current/font/devpdf/map/text.map";
    };
    export = true;
  }}
''
```
See the commit messages for additional details.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `d7f3ff7a71dc1f8714a57fc21f7deeb4cfd3c95a`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- extra-container
- nixos-container
- nixpkgs-manual
- tests.lib-tests

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/536670
base-commit: 3ae2bf9ea384a4d84c2ae08996bd147b6967cbb4
