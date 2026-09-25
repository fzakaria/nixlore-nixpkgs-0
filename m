From: "Mahdi-zarei" <Mahdi-zarei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] throne: 1.2.4 -> 1.3.1
Date: Fri, 25 Sep 2026 04:31:34 +0000
Message-ID: <566708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566708
X-GitHub-Login: Mahdi-zarei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, maintainer of Throne here. I noticed that the Nix packaging has become hard to maintain and messy given our changes in the project. I added in-the-code flags to help build Throne in a way that accommodates the limitations of nix packaging, briefly said:
NKR_PACKAGE, Makes throne use a writable location for its configuration storage directory.
NKR_CORE_IN_PATH, makes Throne try to run the Core from the PATH first.
NKR_DESKTOP_EXEC, fills the Exec section of .desktop files.
NKR_ELEVATION_HINT, Hints the users that they should use the nix Tun module for using Tun mode.

Also, with the `noparentcheck` go build flag, we no longer check for parent/child relation of the core and the GUI.
In the core code, we now check for capabilities as well and if granted, we consider the core to be running as privileged, which solves the need for SUID which cannot be granted in nix packaging.

This PR removes the need for cumbersome patching of the code, and also upgrades Throne to the latest version, 1.3.1.

Other changes in the package:
- The Go build tags now match upstream's `script/build_go.sh`. This adds `with_openvpn` and `with_openconnect`, which the new OpenVPN/OpenConnect profiles need.
- Only the core's main package is built (`subPackages = [ "." ]`), and its check phase is off (`doCheck = false`): that package has no tests, and the phase would redundantly recompile every dependency.
- The rule-set list is bumped.
- I added myself as a maintainer to help keep the package up to date.

The changes were done with the help of Claude AI (Opus 5.5 Max effort), and i reviewed them myself and built them on an Ubuntu machine. Unfortunately since I do not currently have access to a NixOS environment, i was not able to run and test it myself.
I would kindly ask the current maintainers of this package to help with validating and testing the changes here.
@TomaSajt @Aleksanaa

- Built on platform:
  - [X] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/566708
base-commit: 6cb205c37b7c0c39b643163d1b7721b5f9bc0913
