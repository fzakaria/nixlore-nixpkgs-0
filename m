From: "louwers" <louwers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnome-builder: build the user manual
Date: Wed, 11 Nov 2026 08:40:34 +0000
Message-ID: <586619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586619
X-GitHub-Login: louwers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. I noticed that the help page of GNOME Builder was not working.

I slop coded a fix with Claude. Seems to work.

**Before**

https://github.com/user-attachments/assets/c52931aa-e516-4712-9632-b95335c27630

**After**

https://github.com/user-attachments/assets/554b3f41-e7f5-42dc-b924-f4af0d019022

AI summary
The Help action (F1, `app.help`) opens `$out/share/doc/gnome-builder/en/index.html` in a WebKit page, but the Sphinx user manual is only built with `-Dhelp=true`, which defaults to `false`. Builder therefore showed:
```
Error opening file /nix/store/…-gnome-builder-50.0/share/doc/gnome-builder/en/index.html: No such file or directory
```
This enables `-Dhelp=true` and adds `sphinx` and `sphinx-rtd-theme` to `nativeBuildInputs`. The path is compiled into the binary (`PACKAGE_DOCDIR`), so the manual stays in `out`. That adds about 18 MiB to the closure. The libide API reference still goes to `devdoc` as before.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/586619
base-commit: 62d77be25035f04d18c4830dbeaedba8ebc6ed20
