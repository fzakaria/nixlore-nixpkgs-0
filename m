From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jool: Unbreak with linux kernel >= 6.18
Date: Sat, 20 Dec 2025 00:36:14 +0000
Message-ID: <472559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472559
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current version of `jool` is broken with linux >= 6.18, courtesy: some refactoring.
```
       > make -C common                                                                                                                                                                                          
       > make[1]: Entering directory '/build/source/src/mod/common'                                                                                                                                              
       > make -C /nix/store/vai15p6c78y8bvb29napkcwch1j8m7rx-linux-6.18.1-dev/lib/modules/6.18.1/build M=$PWD                                                                                                    
       > make[2]: Entering directory '/nix/store/vai15p6c78y8bvb29napkcwch1j8m7rx-linux-6.18.1-dev/lib/modules/6.18.1/build'
       > make[3]: Entering directory '/build/source/src/mod/common'
       >   CC [M]  rfc7915/4to6.o
       >   CC [M]  rfc7915/6to4.o
       > rfc7915/6to4.c: In function 'compute_flowix64':
       > rfc7915/6to4.c:206:14: error: 'struct flowi4' has no member named 'flowi4_tos'
       >   206 |         flow4->flowi4_tos = xlat_tos(&state->jool.globals, hdr6);
       >       |              ^~
       > rfc7915/6to4.c: In function 'ttp64_ipv4_external':
       > rfc7915/6to4.c:648:26: error: 'struct flowi4' has no member named 'flowi4_tos'
       >   648 |         hdr4->tos = flow4->flowi4_tos;
       >       |                          ^~
       > make[5]: *** [/nix/store/vai15p6c78y8bvb29napkcwch1j8m7rx-linux-6.18.1-dev/lib/modules/6.18.1/source/scripts/Makefile.build:287: rfc7915/6to4.o] Error 1
       > make[4]: *** [/nix/store/vai15p6c78y8bvb29napkcwch1j8m7rx-linux-6.18.1-dev/lib/modules/6.18.1/source/Makefile:2010: .] Error 2
       > make[3]: *** [/nix/store/vai15p6c78y8bvb29napkcwch1j8m7rx-linux-6.18.1-dev/lib/modules/6.18.1/source/Makefile:248: __sub-make] Error 2
       > make[3]: Leaving directory '/build/source/src/mod/common'
       > make[2]: *** [/nix/store/vai15p6c78y8bvb29napkcwch1j8m7rx-linux-6.18.1-dev/lib/modules/6.18.1/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/vai15p6c78y8bvb29napkcwch1j8m7rx-linux-6.18.1-dev/lib/modules/6.18.1/build'
       > make[1]: *** [Makefile:5: all] Error 2
       > make[1]: Leaving directory '/build/source/src/mod/common'
       > make: *** [Makefile:8: common] Error 2
       > make: Leaving directory '/build/source/src/mod'
```
The [patch](https://gitlab.alpinelinux.org/alpine/aports/-/commit/039d64c4c48ab3533c46e012a7e218ce40a5aa9d) borrowed from AlpineLinux unbreaks it.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/472559
base-commit: 704c236d0a9a838d90c963adf1e9ee61652ae82f
