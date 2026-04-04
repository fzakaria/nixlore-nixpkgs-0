From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rke2: Use Go's native FIPS 140-3 compliance mode instead of BoringCrypto
Date: Sat, 04 Apr 2026 11:39:31 +0000
Message-ID: <506579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506579
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://go.dev/doc/security/fips140#goboringcrypto

A side effect (though really the main motivation for this change) is fixing that since 1.26, Go reports versions built with any `GOEXPERIMENT`s with a dash (`go1.26.1-X:boringcrypto`) instead of a space (`go1.25.6 X:boringcrypto`), and tests are currently failing on master because of this:
```console
machine # [   19.871409] rke2[1002]: time="2026-04-04T11:27:31Z" level=fatal msg="Failed to validate golang version: incorrect golang build version - kubernetes v1.35.2 should be built with go1.26.1, runtime version is go1.26.1-X:boringcrypto"
machine # [   19.882605] systemd[1]: rke2-server.service: Main process exited, code=exited, status=1/FAILURE
```
This PR is kind of a bandaid fix, but I think it makes sense considering `GOEXPERIMENT=boringcrypto` is unsupported and getting replaced with this anyway. I'm also hesitant to report the issue to upstream since the versioning change might just be a problem with the nix package.

(Fixes #515110)

cc @rorosen @zimbatm @stefan-bordei

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/506579
base-commit: b37ea7f7b4375c4f8c545a749e8eb768befcfeff
