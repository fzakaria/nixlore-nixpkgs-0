From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] grub: Fix build by updating hash of patch
Date: Wed, 10 Sep 2025 20:14:31 +0000
Message-ID: <441875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441875
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After [mirrors were added for git.savannah.gnu.org](https://lists.gnu.org/archive/html/savannah-users/2025-05/msg00002.html) the fetched patch has a small difference in its formatting so the hash has changed. I fetched this from all three mirrors and I'm getting the same exact patch, so this is not mirror specific.

The diff between the new and old version is:
```
diff /nix/store/c8fmjixgr2i38841xd26z63pmwn5dpg0-23_prerequisite_1_key_protector_add_key_protectors_framework.patch /nix/store/6mi6z9hglcazqdfj1n1fvy4ypkkhvqsy-23_prerequisite_1_key_protector_add_key_protectors_framework.patch
13c13,14
< @@ -1283,6 +1283,11 @@
---
> @@ -1282,6 +1282,11 @@
>    common = disk/raid6_recover.c;
16c17
<  module = {
---
> +module = {
21c22
< +module = {
---
>  module = {
24d24
<  };
```
PS. This might have changed before the mirrors were added, but I noticed this now.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/441875
base-commit: 10600b39a2e5e6135b06e8cac1cf54aaa126ec17
