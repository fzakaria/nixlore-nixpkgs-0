From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openssl: add enableFIPS feature
Date: Sat, 18 Oct 2025 16:56:11 +0000
Message-ID: <453273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453273
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenSSL provides a [validated](https://openssl-library.org/post/2025-03-11-fips-140-3/) FIPS cryptographic module for 3.x, supporting both [FIPS 140-2](https://csrc.nist.gov/pubs/fips/140-2/upd2/final) and [FIPS 140-3](https://csrc.nist.gov/pubs/fips/140-3/final) - (Federal Information Processing Standards). These are essentially cryptographic requirements for U.S. Federal departments and agencies.

This commit adds the `enableFIPS` parameter to `openssl` - set to `false` by default, which runs the [openssl-fipsinstall program](https://docs.openssl.org/master/man1/openssl-fipsinstall/) to generate the fipsmodule.cnf config file, and modifies openssl.cnf to add the FIPS provider.

I'd like to discuss supporting this feature, and get feedback on the modifications I made.

Further Information:
- https://en.wikipedia.org/wiki/FIPS_140
- https://docs.openssl.org/master/man7/fips_module/

~~This would close #324013.~~

---

```
$ echo 'abcd' | ./result-bin/bin/openssl md5

Error setting digest
40678A3ACE7F0000:error:0308010C:digital envelope routines:inner_evp_generic_fetch:unsupported:crypto/evp/evp_fetch.c:375:Global default library context, Algorithm (MD5 : 100), Properties ()
40678A3ACE7F0000:error:03000086:digital envelope routines:evp_md_init_internal:initialization error:crypto/evp/digest.c:271:

$ echo 'abcd' | ./result-bin/bin/openssl sha256
SHA2-256(stdin)= fc4b5fd6816f75a7c81fc8eaa9499d6a299bd803397166e8c4cf9280b801d62c
```
```
$ ./result-bin/bin/openssl list -providers

Providers:
  base
    name: OpenSSL Base Provider
    version: 3.5.2
    status: active
  fips
    name: OpenSSL FIPS Provider
    version: 3.5.2
    status: active
```

---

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/453273
base-commit: 4d86f2810e101742193bb1af12b706a4ac207a88
