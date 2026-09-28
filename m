From: "Pablito2020" <Pablito2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] facter: use system string in debug tools
Date: Mon, 28 Sep 2026 12:32:53 +0000
Message-ID: <567859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567859
X-GitHub-Login: Pablito2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now, the debug tools for facter are not building, and the error is:
```
       error: A definition for option `nixpkgs.hostPlatform' is not of type `string or (attribute set)'. TypeError: The option `nixpkgs.hostPlatform` is neither a value of type `string` nor `attribute set`, Definition values:
       - In `/nix/store/9z4kayk7prpbmy9d9zmjiil3vgzfvsd0-hosts/x86_64-nixos/{hostname}/hardware-configuration.nix': "x86_64-linux"
       - In `/nix/store/xdbb8kpvcyrmlw6cy2c1my7h3xrrayjs-source/lib.nix': "x86_64-linux"
       - In `/nix/store/44zyg8i46md22kjs7hr3bdvia86rpd8p-source/nixos/modules/hardware/facter/system.nix':
```
The explanation of the error (and the fix) is the following one:

`nixpkgs.hostPlatform` has long been declared as:
```nix
type = lib.types.either lib.types.str lib.types.attrs;
apply = lib.systems.elaborate;
```
Older versions of the module system handled `types.either` permissively when definitions mixed the two allowed types. Therefore, definitions such as:
```nix
nixpkgs.hostPlatform = "x86_64-linux";
```
and:
```nix
nixpkgs.hostPlatform = { system = "x86_64-linux"; ... };
```
could coexist.

The newer module-system implementation makes `types.either` strict when merging definitions of different types (since nixpkgs 26.05).

The facter debug configuration assigned the already elaborated `config.nixpkgs.hostPlatform` attribute set to
`hardware.facter.report.system`. This was then fed back into `nixpkgs.hostPlatform`, causing an attribute-set definition to be merged with existing string definitions.

Use `config.nixpkgs.hostPlatform.system` instead, keeping `hardware.facter.report.system` a system string.

This restores evaluation of the nixos-facter debug tools, for example:
```console
nix build .#nixosConfigurations.<hostname>.config.hardware.facter.debug.nix-diff
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/567859
base-commit: d4515b58d7089b2e5d84adb424604a0f578dae16
