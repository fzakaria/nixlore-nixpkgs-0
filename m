From: "terminalnode" <terminalnode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] kotlin-lsp: init at 271.3588.0
Date: Fri, 13 Nov 2026 15:37:40 +0000
Message-ID: <587729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587729
X-GitHub-Login: terminalnode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds [Kotlin/kotlin-lsp](https://github.com/Kotlin/kotlin-lsp) which is an official language server protocol implementation for Kotlin developed by JetBrains (the creators of Kotlin, hence "official").

## Things done
- Added myself to maintainer list.
- Added package `kotlin-lsp` for x86_64-linux, aarch64-linux (tested by building with `--system aarch64-linux`).

Mac version is also available, but since I'm not able to test it I haven't added that. I ran the build on an `x84_64-linux` machine and tried the builds with:
```
nix-build -A kotlin-lsp
./result/bin/kotlin-lsp --version
nix-build -A kotlin-lsp --system aarch64-linux
./result/bin/kotlin-lsp --version
```
From what I understand the latter `./result/bin/kotlin-lsp --version` will automatically run in QEMU.

Verified that the compiled binary was indeed aarch64-linux with:
```
$ file $(readlink -f result)/lib/kotlin-lsp/bin/intellij-server
nix path-info --json ./result | grep -i system
/nix/store/iz51xxs4k7k5pchz482j7dg9s113gw8q-kotlin-lsp-271.3588.0/lib/kotlin-lsp/bin/intellij-server: ELF 64-bit LSB pie executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /nix/store/kv7zvami754wva4ddszyy5p5dnzxa9jd-glibc-2.44-57/lib/ld-linux-aarch64.so.1, for GNU/Linux 3.7.0, BuildID[sha1]=248badc7c662fa4b3d6901190d156c2fd499cb14, not stripped
```

I initially based it on the `kotlin-language-server` package, but ran into some problems with the JVM in which I had assistance from Claude (the LLM) to resolve. It also helped me implement the auto-update which was tested with `nix-shell maintainers/scripts/update.nix --argstr package kotlin-lsp` and says:
```
Enqueuing group of 1 packages
 - kotlin-lsp-271.2085.0: UPDATING ...
 - kotlin-lsp-271.2085.0: DONE.

Packages updated!
```

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/587729
base-commit: 72178486e3b55704064a00a616ee251dc587c78b
