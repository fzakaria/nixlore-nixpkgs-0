From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.options: add `mkEnabledOption`
Date: Mon, 17 Aug 2026 22:24:00 +0000
Message-ID: <553735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553735
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lib.options: add `mkEnabledOption`, a boolean option which defaults to true

Simplify the creation of boolean options enabled by default, which I would say is the third most common kind of option I have seen in NixOS and Home Manager after `mkEnableOption` and `mkPackageOption`

The current workaround is:
```nix
mkEnableOption ... // { default = true ; example = false; }
```
Which I've seen in many place, but here is an instance from the `direnv` option by @Gerg-L :
https://github.com/NixOS/nixpkgs/blob/e5bdc4a41d4c072fe1e3787eaa0320a384741d44/nixos/modules/programs/direnv.nix#L9-L15

And sometimes even with `example` forgotten to be toggled

I also created a common internal helper at https://github.com/NixOS/nixpkgs/pull/553735/changes#diff-b8abdbba66ddbc5583e31b562a5041d1977fd7fe7295d2d4cb8b0170fa1640f1R79-R89 :
```nix
  mkToggleOption =
    {
      default ? false,
      name,
    }:
    lib.mkOption {
      inherit default;
      example = !default;
      description = "Whether to enable ${name}.";
      type = lib.types.bool;
    };
```
Which might be _slightly_ overkill, but I'm a maniac.

An alternative would be to expose the `mkToggleOption` as a `default: name` so both `mkEnableOption` and `mkDisableOption` would be `mkToggleOption false "gh"` / `mkToggleOption true "git"`

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. None used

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
GitHub: https://github.com/NixOS/nixpkgs/pull/553735
base-commit: af9ffeb4c8d0ef879c39692a35d0bdd8ad48036d
