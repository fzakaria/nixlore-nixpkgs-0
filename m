From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] treewide: use mkEnableOption for nixos options that manually do basically the same
Date: Fri, 13 Nov 2026 19:52:28 +0000
Message-ID: <587816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587816
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

done with the following hand written fish scripts:
```fish
set files (rg -U 'mkOption \{\s+(\s*(type = ((with )?(lib\.)?types(\.|; ))bool;|default = false;|example = true;|description = "Whether to enable [^"]*";)){4}\s+\}' nixos/modules --files-with-matches)

for file in $files
    sd -A 'mkOption \{\s+(\s*(type = ((with )?(lib\.)?types(\.|; ))bool;|default = false;|example = true;|description = "Whether to enable ([^"]*)";)){4}\s+\}' 'mkEnableOption "$7"' $file

    sd 'mkEnableOption "(.*[^.]+)\."' 'mkEnableOption "$1"' $file
end
```
```fish
set files (rg -U 'mkOption \{\s+(\s*(type = ((with )?(lib\.)?types(\.|; ))bool;|default = false;|example = true;|description = "Whether to enable [^"]*";)){3}\s+\}' nixos/modules --files-with-matches)

for file in $files
    sd -A 'mkOption \{\s+(\s*(type = ((with )?(lib\.)?types(\.|; ))bool;|default = false;|example = true;|description = "Whether to enable ([^"]*)";)){3}\s+\}' 'mkEnableOption "$7"' $file

    sd 'mkEnableOption "(.*[^.]+)\."' 'mkEnableOption "$1"' $file
end
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587816
base-commit: cb43d6ee833a1ea5e4204f88eafbe9af415f113b
