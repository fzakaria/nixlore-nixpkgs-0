From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mrtg: fix build with gcc15
Date: Mon, 04 May 2026 05:36:29 +0000
Message-ID: <516338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516338
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- #475479 
- https://hydra.nixos.org/build/326833843

```
./src/rateup.c: In function 'image':
./src/rateup.c:264:1: error: old-style function definition [-Werror=old-style-definition]
  264 | image (file, maxvi, maxvo, maxx, maxy, xscale, yscale, growright, step, bits,
      | ^~~~~
./src/rateup.c: In function 'diff':
./src/rateup.c:1156:1: error: old-style function definition [-Werror=old-style-definition]
 1156 | diff (a, b)
      | ^~~~
./src/rateup.c: In function 'readhist':
./src/rateup.c:1228:1: error: old-style function definition [-Werror=old-style-definition]
 1228 | readhist (file)
      | ^~~~~~~~
./src/rateup.c: In function 'update':
./src/rateup.c:1380:1: error: old-style function definition [-Werror=old-style-definition]
 1380 | update (in, out, abs_max, absupdate)
      | ^~~~~~
./src/rateup.c: In function 'main':
./src/rateup.c:1824:1: error: old-style function definition [-Werror=old-style-definition]
 1824 | main (argc, argv)
      | ^~~~
```

Fetched an upstream patch to fix the issue.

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/516338
base-commit: 96259212993a8f286ba5933ab530e29823dfe514
