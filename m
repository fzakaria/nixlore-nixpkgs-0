From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] disktree: skip test that fails on ZFS builders
Date: Tue, 08 Dec 2026 19:57:47 +0000
Message-ID: <599553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599553
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

disktree 1.5.0 fails on Hydra aarch64-linux (https://hydra.nixos.org/build/356368612) and is flaky on x86_64-linux: the same builder failed https://hydra.nixos.org/build/356361392 and passed on retry https://hydra.nixos.org/build/356368613. This skips `disk_usage_is_whole_allocation_units`. Nothing else in the package changes.

The test writes a file and expects at least 100000 bytes of usage, but it reads 512 on Hydra. The builders run on ZFS, where `st_blocks` only updates when the txg commits. fsync goes to the ZIL and doesn't force a commit, so the fsync added in tobi/disktree#109 doesn't help there.

#588472 proposed this skip for 0.11.0 and I closed it without merging. #595017 then bumped to 1.5.0 without the skip, expecting tobi/disktree#109 to fix it. It doesn't on ZFS. The test is the same on upstream main.

I built it on x86_64-linux: 104 + 175 tests passed, 1 filtered out in each suite. I also ran nixpkgs-review locally on x86_64-linux and disktree built fine. I didn't build on aarch64-linux or darwin.

Assisted by Claude Code (claude-opus-5-5); I reviewed the change and this text.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/599553
base-commit: 276ffc24b2c9cfc457b030ea22adea3cb8fbc5f3
