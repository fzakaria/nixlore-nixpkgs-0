From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefoxpwa-unwrapped: 2.20.0 -> 2.20.1
Date: Fri, 09 Oct 2026 19:36:26 +0000
Message-ID: <572226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572226
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/filips123/PWAsForFirefox/releases/tag/v2.20.1
> Web apps should no longer crash at launch on Firefox 158.

Seen failing here: https://hydra.nixos.org/build/349126146

Tested on firefox-devedition 158.0b1:
```sh
$ nix-instantiate --eval -A firefox-devedition-unwrapped.version
"158.0b1"

$ nix-build -I nixpkgs=$(git rev-parse --show-toplevel) \
    --expr '
      with import <nixpkgs> { };
      wrapFirefox (firefoxpwa-unwrapped.override {
        firefoxRuntime = firefox-devedition-unwrapped;
      }) { }
    '
# ...
/nix/store/35qgpj7c6sc8a185434mwcp4xhi5rixz-firefoxpwa-2.20.1

$ ./result/bin/firefoxpwa site launch --version
firefoxpwa 2.20.1

$ ./result/bin/firefoxpwa site launch <site ULID>
# checks out
```## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/572226
base-commit: 302c638c833845cd17f3a34e340bcdcd12496c1f
