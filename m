From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] throne: 1.0.13 -> 1.1.2
Date: Thu, 12 Feb 2026 18:56:46 +0000
Message-ID: <489883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489883
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/throneproj/Throne/releases/tag/1.1.0
https://github.com/throneproj/Throne/releases/tag/1.1.1
https://github.com/throneproj/Throne/releases/tag/1.1.2

**THIS UPDATE HAS A DATABASE CHANGE THAT IS NOT BACKWARDS COMPATIBLE!**
**BEFORE TRYING OUT THIS PR, MAKE A BACKUP OF YOUR `~/.config/Throne` DIRECTORY!**

Notes:
- the `NKR_PACKAGE` cmake flag is no longer supported, we now pass `-appdata` as the last flag when executing the Throne binary.
- the core executable was renamed from `Core` to `ThroneCore`, previously I used `throne-core` instead of `Core`, but now that there is an official name I modified everything to use `ThroneCore`.
  - This does mean that you won't be able to try TUN mode with this PR by only updating  `programs.throne.package`. You'll also need to update the module itself.
    - You can get rid of the original module by doing `disabledModules = [ "programs/throne.nix" ];` and then add the path to the new module to `imports`

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/489883
base-commit: 7f4dfdfbb22bce5da8186abd31ce6c47826505a5
