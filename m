From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] iterm2: 3.6.6 -> 3.6.10
Date: Tue, 21 Apr 2026 15:13:32 +0000
Message-ID: <512113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512113
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR updates iTerm2 to [v3.6.10](https://github.com/gnachman/iTerm2/releases/tag/v3.6.10), bringing in gnachman/iTerm2@eeeefb9475877b861ad8d12502dcbcbe539f9328 which is a release backport of the commit gnachman/iTerm2@a9e745993c2e2cbb30b884a16617cd5495899f86 that fixes the security bug described in the blog post [MAD Bugs: "cat readme.txt" is not safe in iTerm2](https://blog.calif.io/p/mad-bugs-even-cat-readmetxt-is-not), which [reached the front page of Hacker News last week](https://news.ycombinator.com/item?id=47809190).

Expand for commands to run in the iTerm2 repo showing that this security fix commit was absent in earlier 3.6.x releases.
```sh
git merge-base --is-ancestor eeeefb9475877b861ad8d12502dcbcbe539f9328 v3.6.6 ; echo $?
```
```sh
git merge-base --is-ancestor eeeefb9475877b861ad8d12502dcbcbe539f9328 v3.6.9 ; echo $?
```
```sh
git merge-base --is-ancestor eeeefb9475877b861ad8d12502dcbcbe539f9328 v3.6.10 ; echo $?
```
I used the update script from #457938 as follows:
```sh
nix-shell maintainers/scripts/update.nix --argstr package iterm2
```
@emaiax I'm concerned about the fact that @r-ryantm did not automatically open PRs to update iTerm2 after you added this update script, despite the fact that [v3.6.7](https://github.com/gnachman/iTerm2/releases/tag/v3.6.7) was released over two months ago; do you happen to know why? Does the bot only automatically update Linux packages?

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
GitHub: https://github.com/NixOS/nixpkgs/pull/512113
base-commit: cacedc25f1e3ff7dbea36db1165938bc37bcc904
