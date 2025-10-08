From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.filesystem.listFilesRecursive: only flatten once
Date: Wed, 08 Oct 2025 01:01:13 +0000
Message-ID: <449744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449744
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was doing some performance testing on my recursive importing function, and I noticed that `listFilesRecursive` calls `flatten` on every single recursive call. However, `flatten` is recursive - so we can just call it once at the very end.

I listed all the files in nixpkgs (85 thousand!) as a benchmark. This is the performance measured before this patch:
```
❯ hyperfine --warmup 25 --runs 25 'nix-instantiate --eval --expr "with import ./. {}; lib.filesystem.listFilesRecursive ./."'
Benchmark 1: nix-instantiate --eval --expr "with import ./. {}; lib.filesystem.listFilesRecursive ./."
  Time (mean ± σ):     708.6 ms ±   6.2 ms    [User: 397.7 ms, System: 306.0 ms]
  Range (min … max):   699.2 ms … 722.3 ms    25 runs
```
And this is after this patch:
```
❯ hyperfine --warmup 25 --runs 25 'nix-instantiate --eval --expr "with import ./. {}; lib.filesystem.listFilesRecursive ./."'
Benchmark 1: nix-instantiate --eval --expr "with import ./. {}; lib.filesystem.listFilesRecursive ./."
  Time (mean ± σ):     665.2 ms ±   5.9 ms    [User: 361.4 ms, System: 299.8 ms]
  Range (min … max):   654.1 ms … 679.1 ms    25 runs
```
Feel free to test performance yourself. Readability does suffer a little - let me know if there's a more ubiquitous variable name than `internalFunc` here.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/449744
base-commit: 0fe4ceea0dedcec2ef3ef3e89ab6db00ef7dbd7e
