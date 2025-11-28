From: "YDX-2147483647" <YDX-2147483647@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_edusong:_4.0_=E2=86=92_4.2?=
Date: Fri, 28 Nov 2025 04:36:52 +0000
Message-ID: <465824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465824
X-GitHub-Login: YDX-2147483647
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR corrects the version of edusong. The explanation can be found in the `*.nix` file.

The version was previously bumped in #400759.

It looks like the `fetchzip` hash does not need to be updated, as `nix-shell -p edusong` on the unstable channel already uses version 4.2.

However, I don't know how to confirm that the current hash (`sha256-4NBnwMrYufeZbgSiD2fAhe4tuy0aAA5u9tWwjQQjEQk=`) is correct… I need some help here:
```bash
$ nix-prefetch-url --unpack https://language.moe.gov.tw/001/Upload/Files/site_content/M0001/eduSong_Unicode.zip
path is '/nix/store/6ndkwrgc6si0zwqbd36vwsgd12jwz99v-eduSong_Unicode.zip'
1mkpbf0yjdwnpkw5arq09l80xsxjc6h8pab1sw5v2ykq0a7fsi6z

$ nix hash to-base64 --type sha256 1mkpbf0yjdwnpkw5arq09l80xsxjc6h8pab1sw5v2ykq0a7fsi6z --extra-experimental-features nix-command
30TtjgJ4erEL12Gpi6BhsusOEE0AZ1X4vJY36YFbd9Y=

$ curl -LO https://language.moe.gov.tw/001/Upload/Files/site_content/M0001/eduSong_Unicode.zip
$ nix hash path eduSong_Unicode.zip --extra-experimental-features nix-command
sha256-NeOfNf9IXLPBOsDG9XCOsUeuP3FiAOtNeWec/SrvuW8=

$ nix hash to-base32 sha256-NeOfNf9IXLPBOsDG9XCOsUeuP3FiAOtNeWec/SrvuW8= --extra-experimental-features nix-command
0vxrxwmgv737g56yn032f4zswixiirqgbin07b0v6p28zwsrzqrm
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/465824
base-commit: 3e9cc126099e3f6e35c0d88c6a745eaac55ced6f
