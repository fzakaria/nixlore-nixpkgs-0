From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] [release-25.11] Kimai: 2.46.0 -> 2.58.0; fixes 2+ CVEs
Date: Mon, 25 May 2026 16:12:05 +0000
Message-ID: <524084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524084
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've learned the hard way that Kimai's commits are not intended to be
cherry-picked, which complicates backporting changes. So I've decided
to stop cherry-picking patches and instead continue bumping minor
versions, accepting one small functionality change along the way.

For reference, such functionality change happens in [Kimai 2.50.0](https://github.com/kimai/kimai/releases/tag/2.50.0), which "Removed support for file:// urls in Markdown (new parsedown package)". I reckon that this is worth it, compare to security fixes from all versions since then.

The first commit in this PR reverts https://github.com/NixOS/nixpkgs/pull/499270 which diverges NixOS 25.11 and Unstable, then subsequently backports upgrade commits from NixOS Unstable, correcting vendor hashes along the way.

This fixes #511427 and https://github.com/NixOS/nixpkgs/issues/511448 for NixOS 25.11. Kimai 2.57.0 is mentioned to contain "multiple security fixes both fro[m] Kimai and its dependencies". Finally, Kimai 2.58.0 "contains quite a few security related improvements and fixes (yep, LLMs are pretty strong nowadays)".

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/524084
base-commit: 92335cb4ae8c5debfc03e7c47453ff4a4376da2b
