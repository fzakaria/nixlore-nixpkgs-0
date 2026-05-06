From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hexcurse: fix build with gcc15
Date: Wed, 06 May 2026 17:01:04 +0000
Message-ID: <517370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517370
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- #475479 
- #516381
- https://hydra.nixos.org/build/324240722

```
getopt.c: In function 'exchange':
getopt.c:73:1: error: old-style function definition [-Werror=old-style-definition]
   73 | exchange (argv)
      | ^~~~~~~~
getopt.c: In function 'getopt_set_posix_option_order':
getopt.c:98:1: error: old-style function definition [-Werror=old-style-definition]
   98 | getopt_set_posix_option_order (on_or_off)
      | ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
getopt.c: In function '_getopt_internal':
getopt.c:108:1: error: old-style function definition [-Werror=old-style-definition]
  108 | _getopt_internal (argc, argv, optstring, longopts, longind, long_only)
      | ^~~~~~~~~~~~~~~~
getopt.c: In function 'hgetopt':
getopt.c:450:1: error: old-style function definition [-Werror=old-style-definition]
  450 | hgetopt (argc, argv, optstring)
      | ^~~~~~~
cc1: all warnings being treated as errors
```

Fetching a [debian patch](https://sources.debian.org/patches/hexcurse/1.60.0-1/gcc-15.patch/) to fix the problem.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/517370
base-commit: ae0d06514f94fe61409dc5e98a67ec51d3d04b15
