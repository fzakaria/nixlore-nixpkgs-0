From: "alch-emi" <alch-emi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] passhole, python3Packages.pykeepass-cache: init at 1.10.1 and 2.0.3 respectively
Date: Mon, 10 Nov 2025 01:19:55 +0000
Message-ID: <460216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460216
X-GitHub-Login: alch-emi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`passhole`](https://github.com/Evidlo/passhole) is a pass-inspired command-line interface for the open-source password management database format used by KeePassXC.  It served as the inspiration for [`keepmenu`](https://github.com/firecat53/keepmenu/) (currently in Nix) and is, in my opinion, the most ergonomic CLI interface to Keepass databases.

[`pykeepass-cache`](https://github.com/libkeepass/pykeepass_cache) is a dependency of passhole which wraps an `pykeepass` (already in nix) and runs in the background as a daemon, thus providing the ability for `passhole` leave the database unlocked for a brief period of time after execution completes, meaning the user won't need to re-enter their password on successive runs.

Notes:  I needed to include a patch for `passhole` which hasn't been included in a release yet.  The patch has been accepted upstream, but is still pending a release, and may be for some time.  I wasn't sure what nixpkg's preference is about packaging a `-unstable-` version versus including a patch, but I went with the later.  I'm happy to change my approach if need be!

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/460216
base-commit: 400156fe527ab6b54cf6f70cca2c8385548a29c4
