From: "LuckShiba" <LuckShiba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dms-greeter: fix auto login
Date: Mon, 02 Mar 2026 00:40:31 +0000
Message-ID: <495667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495667
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #473688

Fixes auto-login functionality in dms-greeter module. Before, the module was incorrectly trying to access `services.displayManager.autoLogin.command`, which does not exist. I updated it for getting the session from `config.services.displayManager.sessionData.autologinSession`, as used by other greeters modules in Nixpkgs.

Note that greetd expects the command rather than the session .desktop name (which is what `autoLoginSession` is), so I made a small bash script to find the .desktop file and get the command from the line starting with `Exec=`. Let me know if there's a better way of finding/parsing the .desktop file instead. The script for finding the command name is ran on build time with `pkgs.runCommand`, so this avoids boot errors if the .desktop file can't be found/parsed by giving the error on build time instead.

Tested functionality in my system, with
```nix
services.displayManager.autoLogin = {
  enable = true;
  user = "luckshiba";
};
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/495667
base-commit: 2e270245c4ea0bb0a8f81db270b2b5c26d5b80ea
