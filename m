From: "lnk3" <lnk3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] appimageTools.wrapType2: fnOrAttrs argument support
Date: Wed, 13 May 2026 09:27:11 +0000
Message-ID: <519730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519730
X-GitHub-Login: lnk3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added support for passing a function (as well as an attrset) to `appImageTools.wrapType2`. Now either of the following derivation is supported:
```nix
{
  appimageTools,
  fetchurl,
}:
let
  version = "1.0.1";
in
appimageTools.wrapType2 {
  pname = "Dusk";
  inherit version;
  src = fetchurl {
    url = "https://github.com/TwilitRealm/dusklight/releases/download/v${version}/Dusk-v${version}-linux-x86_64.AppImage";
    hash = "sha256-kcRqd/XlBx/Kx6UsIYIaknzi6TAbuzckZ1sgQHcfUBc=";
  };
}
```
```nix
{
  appimageTools,
  fetchurl,
}:
appimageTools.wrapType2 (a: {
  pname = "Dusk";
  version = "1.0.1";
  src = fetchurl {
    url = "https://github.com/TwilitRealm/dusklight/releases/download/v${a.version}/Dusk-v${a.version}-linux-x86_64.AppImage";
    hash = "sha256-kcRqd/XlBx/Kx6UsIYIaknzi6TAbuzckZ1sgQHcfUBc=";
  };
})
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests]. `rg appimage nixos/tests` no result
  - [ ] [Package tests] at `passthru.tests`. `rg test pkgs/build-support/appimage/` no result
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality. `rg appimage lib/tests/` showed no result
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/519730
base-commit: fff01864e6ad190854821934b9d453075c280a2c
