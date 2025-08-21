From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gowitness: buildGo123Module -> buildGoModule
Date: Thu, 21 Aug 2025 21:38:35 +0000
Message-ID: <435678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435678
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/49faa36ea1e8d319e7e4ca3bfd293fb09d3ee3b0 unpinned the module builder, but didn't remove its usage
```console
┏━ Dependency Graph:
┃             ┌─ ✔ apple-sdk-11.3 ⏱ 4m46s
┃          ┌─ ✔ stdenv-darwin 
┃       ┌─ ✔ cups-headers-2.4.12 ⏱ 50s
┃       │        ┌─ ✔ libtool-2.5.4 ⏱ 47s
┃       │        │     ┌─ ✔ texinfo-7.2 ⏱ 2m51s
┃       │        │  ┌─ ✔ autoconf-2.72 ⏱ 25s
┃       │        ├─ ✔ automake-1.18.1 ⏱ 17s
┃       │     ┌─ ✔ autoreconf-hook 
┃       │  ┌─ ✔ oniguruma-6.9.10 ⏱ 1m12s
┃       │  │  ┌─ ✔ gnum4-1.4.20 ⏱ 3m26s
┃       │  │  │     ┌─ ✔ perl-5.40.0 ⏱ 21m58s
┃       │  │  │  ┌─ ✔ libxcrypt-4.4.38 ⏱ 39s
┃       │  │  ├─ ✔ perl-5.40.0 ⏱ 4m57s
┃       │  ├─ ✔ bison-3.8.2 ⏱ 10m17s
┃       ├─ ✔ jq-1.8.1 ⏱ 35s
┃    ┌─ ✔ apple-sdk-12.3 ⏱ 2m59s
┃ ┌─ ✔ go-1.25.0 ⏱ 1m50s
┃ ✔ gowitness-3.0.5 ⏱ 41s
┣━━━ Builds           │ Downloads        │ Host                             
┃        │ ✔ 35 │     │     │      │     │ localhost                        
┃        │      │     │     │ ↓ 46 │     │ https://cache.nixos.org          
┗━ ∑ ⏵ 0 │ ✔ 35 │ ⏸ 0 │ ↓ 0 │ ↓ 46 │ ⏸ 0 │ Finished at 00:19:17 after 44m21s
/nix/store/5fqk12cjbdqszb1spfqqqbldizxsp5r8-gowitness-3.0.5
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/435678
base-commit: a9865704e758300a8ba65f6a485c1c1be0b36d1a
