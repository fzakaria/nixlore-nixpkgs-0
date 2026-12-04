From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] minimal-bootstrap.libstdcxx: build with proper thread support
Date: Fri, 04 Dec 2026 20:29:08 +0000
Message-ID: <597636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597636
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the gcc built by minimal-bootstrap was unable to build c++ programs using `std::mutex` and similar, as libstdc++ didn't define `_GLIBCXX_HAS_GTHREADS` and several of the standard library threading features were thus compiled out.

from what we can tell, this is a product of doing standalone builds in the gcc-ng style, as the files from the libgcc source tree aren't in the place that libstdc++ expects. fix that by copying the relevant header for posix threads into the place where the build process expects it.

similar to the hack in the top-level gcc-ng, which has much more (llm?) explanation:
https://github.com/NixOS/nixpkgs/blob/f85528482aeb8dfa659c91ff3514ecf0913fbba5/pkgs/development/compilers/gcc/ng/common/libstdcxx/default.nix#L189-L216

i'm not 100% this is the right way to turn this knob, but it seems approximately correct to me.

discovered while working on #597588, where this fixed building `cmakeMinimal`. i don't know if y'all want this fix separately if there's no current use for it in minboot, but i figured i'd send it separately because it seems useful even if we don't want the rest of that zlib pr.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. (tested compiling a really basic c++ program using std::mutex with the `minimal-bootstrap.gcc-glibc` produced with these changes)
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`. (`minimal-bootstrap.tests`)
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597636
base-commit: 42f946b2173c646eb6814ff8cd62749b653987d1
