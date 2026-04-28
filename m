From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] groff: Add patch addressing performance regression
Date: Tue, 28 Apr 2026 18:21:51 +0000
Message-ID: <514498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514498
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue #513348 reports a significant performance regression from groff 1.23.0 to groff 1.24.1 when displaying large (~11MB ~380k lines) manpages, e.g. `configuration.nix.5`.

Using the following command `time groff -Tascii -Wall -man configuration.nix.5 >/dev/null` (where configuration.nix.5 is the gunzipped version of `/run/current-system/sw/share/man/man5/configuration.nix.5.gz` copied from one of the community linux-builders) the processing times for the different groff version are as follows:

| groff version | processing time | regression delta
| --- | --- | ---
| 1.23.0 | 3.41s | —
| 1.24.1 | 10.87s | +7.46s
| 1.24.1 + patch proposed in this PR | 4.12s | +0.71s

The issue is known and fixed upstream (see [upstream bug report](https://savannah.gnu.org/bugs/?68145) and [related mailing list thread](https://lists.gnu.org/archive/html/groff/2026-03/msg00087.html))

Unfortunately the upstream commits ([c10be40a3](https://cgit.git.savannah.gnu.org/cgit/groff.git/commit/?id=c10be40a3d2ab6223b2d06c60a3ca9fc452bfa47), [b5ede708b](https://github.com/NixOS/nixpkgs/compare/b5ede708b92afcb581d0271c92a5863a8264a84a), [95d2d0a25](https://github.com/NixOS/nixpkgs/compare/95d2d0a2504e8131a251a9142fd39eca3e453847)) do not apply cleanly onto the 1.24.1 source archive, so I went ahead and created a single custom patch (using `git show $SHA > ${SHA}.patch ; git apply --include='src/devices/grotty/*' ${SHA}.patch`)

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/514498
base-commit: 1b5c3778e53c29957be8f2c24d311b076a9604fc
