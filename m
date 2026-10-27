From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] iptables: fix arm build failure
Date: Tue, 27 Oct 2026 20:21:03 +0000
Message-ID: <579778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579778
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails on ARM64

```
  error: Cannot build '/nix/store/axd404kssvvsvys8pf8ybwkym9a9af0d-iptables-1.8.13.drv'.
         Reason: builder failed with exit code 2.

  > libtool: compile:  gcc ... -c xtoptions.c ...
  > In file included from .../glibc-2.44-57-dev/include/bits/sigcontext.h:30,
  >                  from .../glibc-2.44-57-dev/include/signal.h:301,
  >                  from .../glibc-2.44-57-dev/include/sys/wait.h:36,
  >                  from xtables.c:37:
  > .../glibc-2.44-57-dev/include/asm/sigcontext.h:81:9: error: unknown type name '__u128'; did you mean '__u32'?
  > make[2]: *** [Makefile:493: libxtables_la-xtables.lo] Error 1
  > make[2]: Leaving directory '/build/iptables-1.8.13/libxtables'
  > make[1]: *** [Makefile:541: all-recursive] Error 1
  > make: *** [Makefile:450: all] Error 2
```

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579778
base-commit: b499a9ea7e41c30cdcab56db8727836f85320da8
