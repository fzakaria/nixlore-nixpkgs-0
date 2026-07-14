From: "aliheidary1381" <aliheidary1381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Updated and added runtime dependencies for flacon, varia, patool, and cantor, and added a new package: tabby-term
Date: Tue, 14 Jul 2026 13:04:48 +0000
Message-ID: <541791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541791
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Tabby](https://tabby.sh/) is a modern FOSS terminal emulator built with Electron. Plugins are available for better integration with AI tools. I'm using it for some time now, and haven't noticed any runtime issues with the build. [#425256](https://github.com/NixOS/nixpkgs/pull/425256) builds the electron package from source, but hasn't seen progress for more than a year.

The current version of varia fails to communicate with D-Bus, because the `dbus-next` python lib is missing as a runtime dependency. I've also bumped the version to 2026.3.27, which also has added deno and 7zip as runtime dependencies.
This PR would also fix this draft: [#480013](https://github.com/NixOS/nixpkgs/pull/480013)

The new flacon version has migrated to qt6.

The current patool derivation fails to build. I fixed the tests.

The current cantor derivation had two missing backends (R and Julia), runtime dependencies, and some optional packages. This PR fixes them all.

Note: I haven't tested Tabby for arm64. Tho the x64 build is working fine on my device. There's also dmg packages in the release page, but I don't know how to use them. Any help from anyone who knows how to make a aarch64-darwin derivation using dmg or zip prebuilt packages is appreciated.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/541791
base-commit: 41ce788712d848e9765fb2019d9f5f8be97fa7bd
