From: "korken89" <korken89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.wxpython_4_3: init at 4.3.2, kicad: use wxwidgets_3_3
Date: Wed, 14 Oct 2026 09:34:19 +0000
Message-ID: <573953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573953
X-GitHub-Login: korken89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes #560801. Switching KiCad to wxwidgets_3_3 alone breaks Python plugins, since wxPython was built against wxwidgets_3_2 (as found by @lorenz). As wxWidgets 3.3.x is a development series, this adds `python3Packages.wxpython_4_3` (4.3.2, targets wxWidgets 3.3.4) and leaves `wxpython` on 3.2. KiCad moves over together with kikit and interactive-html-bom, as they load wxPython alongside KiCad's pcbnew.

`wxpython_4_3` skips the `dox etg sip` steps. Regenerating with our sip 6.16.1 fails to compile, while the sdist ships bindings generated with sip 6.17.1 from the wx v3.3.4 tag.

Tested on x86_64-linux: KiCad loads Python plugins, wxPython smoke test on Python 3.13 and 3.14, kikit and interactive-html-bom build and run against the new wxPython.

Claude Code (Claude Opus 5.5) was used to investigate, write the changes and draft this description. I have reviewed the changes and the test results.

cc @mjoerg @AH-Hammi @wegank

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573953
base-commit: 3f5995693ea45d8cee6ceae0f8a72b46ebcfcca0
