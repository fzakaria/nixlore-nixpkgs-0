From: "wishfort36" <wishfort36@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rivalcfg: Place the udev rules where the package expects them
Date: Mon, 14 Sep 2026 19:14:52 +0000
Message-ID: <563299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563299
X-GitHub-Login: wishfort36
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to change settings on the mice, `rivalcfg` needs some udev rules that lets it speak with the mice. The program assumes that the proper udev rules are set if it finds a file at `/etc/udev/rules.d/99-steelseries-rival.rules`, which is a [hardcoded](https://github.com/flozz/rivalcfg/blob/f16c521e36635e447372336561c085eeb854b2b8/rivalcfg/udev.py#L18) string. `rivalcfg` has had this functionality for a bit more than 6 years, since [this](https://github.com/flozz/rivalcfg/commit/9e46b8cf13311c318b82cdb50babcc0a19730964) commit. If it doesn't find a file at this location, then it complains a bit in stderr and proposes a solution, and then runs as it otherwise would:
```sh
~ $ rivalcfg -d rainbow # works
W: udev rules are not installed. You may not be able to open the device using a regular user.
   Run 'rivalcfg --update-udev' as root to fix.

~ $
```
The proposed solution will obviously not work on NixOS as `/etc` is read-only.

This PR fixes the error on NixOS with the udev rules set up (`services.udev.packages = with pkgs; [ rivalcfg ]` in addition to installing the package) by having the package put the udev rules in the location the program expects them. Currently the package uses `/etc/udev.d/rules/99-rivalcfg.rules`, which better expresses where the file comes from, but is not where the program expects them to be.

## Things done

- Built on platform:
  - [x] x86_64-linux (NixOS)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/563299
base-commit: 40046ff2e5a77a836176f89a668449c65ddf5b5d
