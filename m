From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/wpa_supplicant: replace `script`, remove dependency on bash
Date: Fri, 07 Aug 2026 07:10:11 +0000
Message-ID: <550103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550103
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main goal of this PR is to replace the `script` attribute from the wpa_supplicant systemd service(s) with other systemd directives , in order to make it usable with the bashless profile.

The hard part to solve here was the autodetection loop. The intended replacement logic is as following:

- We use `find` and `sed` to shape the argument string for `wpa_supplicant`, similar to what was being done in the bash for loop in the previous implementation. The flags will be picked up on `ExecStart` through `EnvironmentFile`.
- We use `Restart=on-failure` with `StartLimitIntervalSec=0` to loop endlessly to handle missing devices during boot.

I've spent some time looking at #127595 and the related issues. The replacement solution I'm proposing is arguably worse, as it changes service from reacting to udev events to essentially polling for devices. However, I haven't found any good way to await udev events without resorting to using the shell (apart from maybe making a different type of wrapper). I played around with path activation, but fsnotify is no good on sysfs. Using a restart loop removes a potential race condition of having the udev event appear inbetween the `find` and the `grep` for what it's worth (I haven't verified this is a real bug, it just seems likely from looking at the code).

All NixOS tests are passing (`nix build .#nixosTests.wpa_supplicant.{basic,imperative,saeOnly,mixedUsingSae,mixedUsingWpa2,legacy,bssidGuard} -L`)

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/550103
base-commit: 1f6937a53b69ebaddb638dde231469c8fe8ad486
