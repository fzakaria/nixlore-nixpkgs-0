From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nextpnr: 0.8 -> 0.9
Date: Sun, 14 Sep 2025 08:49:31 +0000
Message-ID: <442852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442852
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/439087 and closes #437337

Things of note:
* nextpnr v0.9 adds support for the [gatemate](https://www.colognechip.com/programmable-logic/gatemate/) microarchitecture in himbaechel, however [prjpeppercorn does not currently allow for reproducible builds](https://github.com/YosysHQ/prjpeppercorn/issues/9), this is why it's excluded from the build.
* I removed `prjxray` along with `xilinx` from the target architectures, because it [cannot be built without vivado](https://github.com/f4pga/prjxray?tab=readme-ov-file#step-1) and further bootstrapping steps are needed for prjxray which haven't been done so far. The previous version made it appear like `xilinx` was being built, but the [default target device list was empty](https://github.com/YosysHQ/nextpnr/commit/1d4b0eeac429766f7feaa96f346867e96c078817#diff-ebeefe6dac2acc74d86b5b5f1704577c84163858ae10cd57333a2673cc69c593L31-L32), so [no actual devices were available](https://hydra.nixos.org/build/305372633/nixlog/1) (search for `Enabled Himbaechel-Xilinx devices: `).
* apycula update 0.21 -> 0.25

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/442852
base-commit: 59a190dde01a23aad233f9e50364f7f65c9a02e1
