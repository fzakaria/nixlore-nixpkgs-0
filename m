From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] basedpyright: remove references to nodejs source
Date: Tue, 24 Mar 2026 12:09:06 +0000
Message-ID: <503029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503029
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The keytar native module's build artifacts contain hardcoded paths to nodejs-slim and nodejs-source, pulling them into the runtime closure. Remove these build artifacts to reduce closure size.

Before (original):
```console
$ nix-store --query --references /nix/store/...basedpyright-1.38.2 | grep node
/nix/store/...-nodejs-slim-24.13.0
/nix/store/...-nodejs-slim-24.13.0-npm
/nix/store/...-nodejs-24.13.0-source
/nix/store/...-nodejs-24.13.0
```
Closure size: 844.6 MiB
After (with PR):
```console
$ nix-store --query --references /nix/store/...basedpyright-1.38.2 | grep node
/nix/store/...-nodejs-24.13.0
```
Closure size: 555.6 MiB

AI disclosure: This PR was created with assistance of opencode. Changes were reviewed and built/tested locally.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/503029
base-commit: 325dc7385efdd9d6a051646c8552f9ac87675b4b
