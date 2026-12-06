From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cargo: drop obsolete comment about system libgit2
Date: Sun, 06 Dec 2026 21:20:27 +0000
Message-ID: <598465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598465
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this hasn't been true for some time, and since 2b9f1c9bb7455612d76382f3191fd1a4a7e6818c, cargo links to our nixpkgs libgit2 anyway.

```console
$ ldd /nix/store/r5l3waivsxg5blb9dbns0r134iiyrf01-cargo-1.99.1/bin/.cargo-wrapped | head -n 5
        linux-vdso.so.1 (0x000075ea8f6a2000)
        libsqlite3.so => /nix/store/ylydwkhiq08ipqmw3xwdd6zivd9vbr7p-sqlite-3.54.0/lib/libsqlite3.so (0x000075ea8da4a000)
        libgit2.so.1.9 => /nix/store/y4w0rwn8qgkvv67mprdipcvp9nw2jgn4-libgit2-1.9.7-lib/lib/libgit2.so.1.9 (0x000075ea8d8c3000)
        libssh2.so.1 => /nix/store/1nlgh3gk1lyn59d1zcw71ksp0x2a15ih-libssh2-1.11.1/lib/libssh2.so.1 (0x000075ea8f64e000)
        libssl.so.3 => /nix/store/riyapa7ii5bv910nr7gcdb5qz37371zw-openssl-3.5.9/lib/libssl.so.3 (0x000075ea8d79e000)

$ /nix/store/r5l3waivsxg5blb9dbns0r134iiyrf01-cargo-1.99.1/bin/cargo -vV
cargo 1.99.0 (5f94df478 2026-08-27)
release: 1.99.0
commit-hash: 5f94df4789f005f9a352888e8355ffc645b7ed0e
commit-date: 2026-08-27
host: x86_64-unknown-linux-gnu
libgit2: 1.9.7 (sys:0.21.0 system)
libcurl: 8.23.0 (sys:0.4.90+curl-8.21.0 system ssl:OpenSSL/3.5.9)
os: NixOS 27.5.0 (axolotl) [64-bit]
```

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/598465
base-commit: 911bebeff24c06918d9e18efcb9c37a995877485
