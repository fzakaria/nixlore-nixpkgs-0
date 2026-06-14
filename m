From: "aaravrav" <aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] trivalent: init at 149.0.7827.114-445306
Date: Sun, 14 Jun 2026 16:12:39 +0000
Message-ID: <531708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531708
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the [Trivalent](https://github.com/secureblue/Trivalent) browser. Closes #352131

However some issues need to be sorted out before the PR is mergeable:
- [ ] A volunteer maintainer with commit rights needed as per the nixpkgs browser policy.
- [x] ~Whether to port the `bwrap` hardening layer: Trivalent's Fedora launcher uses `brwap`. Im not aware of any other browser doing this in nixpkgs.~ As discussed in #trivalent-dev in secureblue's Discord, "the bwrap layer isnt needed, really. Its mostly to remove hardened_malloc, not for significant security". The included wrapper already clears `LD_PRELOAD`, `LD_AUDIT`, and `LD_PROFILE`, which covers the hardened_malloc issue.
- [ ] How to adapt Trivalent's GPU sandbox allowlists to NixOS:  Some of Trivalent's GPU sandbox hardening is incompatible with NixOS because it references paths like `/usr/lib64/...`. This is done via the `--libgallium-version` flag which is passed by default upstream but is disabled in this PR for now. I am not sure what these paths should be changed to for NixOS.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/531708
base-commit: 33e384a4ed8974d3cf56c744a7fd1f8f9090571b
