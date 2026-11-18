From: "znaniye" <znaniye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] renode-bin: fix build with python 3.14; renode-unstable{,-bin}: set pos for nixpkgs-update
Date: Wed, 18 Nov 2026 16:31:27 +0000
Message-ID: <589986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589986
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-update logs:
- https://nixpkgs-update-logs.nix-community.org/renode-unstable/2026-11-18.log
- https://nixpkgs-update-logs.nix-community.org/renode-unstable-bin/2026-11-07.log
```
Old version 1.17.0-unstable-2026-10-12" not present in master derivation file with contents: {
  buildDotnetModule,
```
```
$ nix eval --raw -f . renode-unstable.meta.position
# before: pkgs/by-name/re/renode/package.nix:228
# after:  pkgs/by-name/re/renode-unstable/package.nix:18
```
```
ERROR: test_with_detached_io_buffer (test_compat.TestIsATty.test_with_detached_io_buffer)
  File "/build/source/src/robot/utils/misc.py", line 118, in isatty
    if hasattr(stream, 'buffer') and stream.buffer is None:
ValueError: underlying buffer has been detached
```
Upstream fix: https://github.com/robotframework/robotframework/commit/ca249542582f

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/589986
base-commit: 014e4a42cf2cf2b20ef13de2df40143423ca76aa
