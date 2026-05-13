From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ob-xf: set strictDeps and __structuredAttrs
Date: Wed, 13 May 2026 21:55:30 +0000
Message-ID: <519933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519933
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **ob-xf: set strictDeps and __structuredAttrs**
- **ob-xf: add missing optional dependencies**

fix https://github.com/NixOS/nixpkgs/actions/runs/25826931072/job/75882374953

While at it, I saw these in the build log:
```
ob-xf> --   Found fontconfig, version 2.17.1
ob-xf> Package expat was not found in the pkg-config search path.
ob-xf> Perhaps you should add the directory containing `expat.pc'
ob-xf> to the PKG_CONFIG_PATH environment variable
ob-xf> Package 'expat', required by 'fontconfig', not found
ob-xf> Package expat was not found in the pkg-config search path.
ob-xf> Perhaps you should add the directory containing `expat.pc'
ob-xf> to the PKG_CONFIG_PATH environment variable
ob-xf> Package 'expat', required by 'fontconfig', not found
ob-xf> Package expat was not found in the pkg-config search path.
ob-xf> Perhaps you should add the directory containing `expat.pc'
ob-xf> to the PKG_CONFIG_PATH environment variable
ob-xf> Package 'expat', required by 'fontconfig', not found
ob-xf> Package expat was not found in the pkg-config search path.
ob-xf> Perhaps you should add the directory containing `expat.pc'
ob-xf> to the PKG_CONFIG_PATH environment variable
ob-xf> Package 'expat', required by 'fontconfig', not found
```
```
ob-xf> -- Checking for module 'libcurl'
ob-xf> --   No package 'libcurl' found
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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/519933
base-commit: e1fc811c152c3df8b057281915fab39ca38fb9f9
