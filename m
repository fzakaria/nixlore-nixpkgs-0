From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libhwy: split in several outputs and enable shared libs
Date: Fri, 28 Aug 2026 23:19:11 +0000
Message-ID: <557544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557544
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Before this change:
```console
$ du -sh "$(nix-build -A libhwy)"        
8.9M    /nix/store/l71xwd2dvawcswgpi64pmpvki33fm8bh-libhwy-1.4.0
```
After this change:
```console
$ du -sh "$(nix-build -A libhwy)"
96K     /nix/store/crf9pyb85047d7ra3fkk9phw6md305yn-libhwy-1.4.0
$ du -sh "$(nix-build -A libhwy.contrib)" 
3.3M    /nix/store/s9xgg32g3dj3187xrm8a47j6j8rsg8bh-libhwy-1.4.0-contrib
$ du -sh "$(nix-build -A libhwy.dev)" 
4.6M    /nix/store/4jlrw2cy0q0grs7851hgh583by8166kc-libhwy-1.4.0-dev
```
Users who only need the core library can avoid downloading the heavy contrib extension.

I'm also removing the `GTEST_*` CMake flags that were reported as unused.

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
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
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/557544
base-commit: 5618046de6e2c274c1b076fa09734cbfb4ed5c24
