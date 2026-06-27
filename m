From: "AchmadFathoni" <AchmadFathoni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gimp: install missing pygimp.interp for plugins
Date: Sat, 27 Jun 2026 12:38:53 +0000
Message-ID: <536022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536022
X-GitHub-Login: AchmadFathoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done
1. Remove the `hardcode-plugin-intepreters.patch` since Meson only built it on Windows/Macos
2. Create `pygimp.interp` at `postInstall` with shebang & extensions  registration, see [this](https://gitlab.gnome.org/GNOME/gimp/-/raw/master/data/interpreters/default.interp):
```
python3=/nix/store/<hash>-python3-3.12-env/bin/python3
:Python:E::py::/nix/store/<hash>-python3-3.12-env/bin/python3:
```
This fixes the error
```
Traceback (most recent call last):
  File "/home/toni/.config/GIMP/3.0/plug-ins/gimp3_upscale/gimp3_upscale.py", line 23, in <module>
    import gi  # type: ignore
    ^^^^^^^^^
ModuleNotFoundError: No module named 'gi'
```
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/536022
base-commit: 0d71a43173188403b6c562a77e491000c487a443
