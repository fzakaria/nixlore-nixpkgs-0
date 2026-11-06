From: "LashaKamadadze" <LashaKamadadze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] automaticcomponenttoolkit: 1.6.0 -> 1.6.0-unstable-2023-09-04
Date: Fri, 06 Nov 2026 13:13:18 +0000
Message-ID: <584007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584007
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

moves this to buildGoModule instead of a hand-written `go build`. the v1.6.0 tag has no go.mod, so this goes to the head of upstream's master, which is 2 commits after the 1.6.0 release: it adds go.mod and formats the go files. it still reports v1.6.0. the newer alpha tags are on another line of development and don't have a go.mod, so i stayed off those.

the old build left the go path in the binary, which kept the go toolchain in the closure. buildGoModule passes -trimpath, so the closure goes from 262 MiB to 5.9 MiB.

tested on x86_64-linux: ran `act` on upstream's libPrimes.xml example with the old and new builds. both generate 60 files, and the only differences are random GUIDs in 2 of them.

`nixpkgs-review` on x86_64-linux: 11 packages build, 0 failures, including lib3mf (which runs this during its build), openscad, meshlab and pymeshlab.

Parts of this were done with AI assistance (Claude Code), including the testing. I reviewed all of the changes.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/584007
base-commit: 0301d3c37d6dc86e945841c36a6ef9499a5ef8eb
