From: "30350n" <30350n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] klipper: support using indented strings in settings
Date: Tue, 26 May 2026 13:25:35 +0000
Message-ID: <524448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524448
X-GitHub-Login: 30350n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is currently no good way to define klipper gcode_macros via `klipper.settings`.

You can either use a list of strings (no thanks):
```nix
"gcode_macro TEST".gcode = [
    "G91"
    "G90"
];
```
=>
```ini
[gcode_macro TEST]
gcode:
  G91
  G90
```
or a normal string (this is what I've seen most people do):
```nix
"gcode_macro TEST".gcode = "
    G91
    G90
";
```
=>
```ini
[gcode_macro TEST]
gcode:
    G91
    G90
```
(This is a valid klipper config more or less by coincidence.)

What any sane person would rather do is simply:
```nix
"gcode_macro TEST".gcode = ''
    G91
    G90
'';
```
=>
```ini
[gcode_macro TEST]
gcode:G91
G90
```
But this currently results in an **invalid** klipper config (note the missing indentation).

This change overrides `mkKeyValue` to check for multiline strings (`lib.hasInfix "\n"`) and adds indentation, aswell as a leading newline to them. The current implementation results in indented-strings being formatted nicely:
```nix
"gcode_macro TEST".gcode = ''
    G91
    G90
'';
```
=>
```ini
[gcode_macro TEST]
gcode:
  G91
  G90
```
while the other two methods receive an extra leading newline, aswell as some extra indentation. This should never result in an invalid klipper config, but will possibly result in "uglier" formatting than before. (This could be resolved by checking if the multiline string is already indented and already starts with a newline, before applying each, but I've decided against that for simplicities sake.)

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/524448
base-commit: 97581bc7ab7e0df73479438cceda6b60c72be2dd
