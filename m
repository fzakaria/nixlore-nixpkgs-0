From: "zernix2077" <zernix2077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bat: fix escaping of shell settings values
Date: Wed, 22 Jul 2026 16:41:28 +0000
Message-ID: <544606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544606
X-GitHub-Login: zernix2077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`programs.bat.settings` values are converted with `toString` when generating the config, and the result is later parsed by the shell. This breaks whenever a value contains spaces, such as theme names.

For example, setting:
```nix
programs.bat.settings.theme = "Catppuccin Frappe";
```
produces the config line `--theme=Catppuccin Frappe`, which the shell then splits into two separate arguments. This causes `bat` to fail with:
```
[bat error]: 'Frappe': No such file or directory (os error 2)
[bat warning]: Unknown theme 'Catppuccin', using default.
```

As a workaround, users can wrap the value in extra quotes (e.g. `"'Catppuccin Frappe'"`), but the proper fix is to escape these values correctly for the shell.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/544606
base-commit: 8779735d475ed6c4342d6521466c895826bf1849
