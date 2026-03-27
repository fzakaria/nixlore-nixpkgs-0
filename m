From: "FZDSLR" <FZDSLR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] node-red: fix cross compilation
Date: Fri, 27 Mar 2026 12:50:51 +0000
Message-ID: <504093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504093
X-GitHub-Login: FZDSLR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix compile error like `../bin/jq: cannot execute binary file: Exec format error` when doing cross compilation.

The error occurs because `${lib.getExe jq}` gets a host-platform jq, not the build-platform one.
```
legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.node-red.postPatch
"/nix/store/pjxz39hsykjly1dj8vmiwmiw6nbd9k53-jq-aarch64-unknown-linux-gnu-1.8.1-bin/bin/jq '. += {\"bin\": {\"node-red\": \"packages/node_modules/node-red/red.js\", \"node-red-pi\": \"packages/node_modules/node-red/bin/node-red-pi\"}}' package.json > package.json.tmp\nmv package.json.tmp package.json\n"
```
The following packages have been successfully built on an x86-linux machine:
- `node-red`
- `pkgsCross.aarch64-multiplatform.node-red`
- `pkgsCross.riscv64.node-red`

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
GitHub: https://github.com/NixOS/nixpkgs/pull/504093
base-commit: c4fbd818f0007468c1ea412f5d5b657403a50f8b
