From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spotatui: 0.48.0 -> 0.49.0, enable __structuredAttrs and strictDeps
Date: Wed, 25 Nov 2026 13:14:39 +0000
Message-ID: <593058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593058
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates spotatui and enables `__structuredAttrs` and `strictDeps` for the package.

Upstream has [eliminated vendored CA roots](https://github.com/LargeModGames/spotatui/pull/1012), so we can tick off spotatui in #576544.

`nix-cacert-scan` shows:
```
$ cacert-scan --path result/
patterns: 309
{"nar":"result/","file":"result/bin/spotatui","size":24708744,"magic":"elf","formats":["der"],"pem_certs":0,"known_roots":[],"watch":[],"watch_spki":["EM DV TLS CA - G3B","EM DV TLS CA - G3C","EM EV TLS CA - G3B","EM EV TLS CA - G3C","EM OV CS CA - G3B","EM OV CS CA - G3C","EM OV TLS CA - G3B","EM OV TLS CA - G3C"],"spki_hash":[],"sha256":"a806320fa253684d38e28b24bb83b61b8cb580762c5e44daf66be627ddbe5f4a","note":null}
files=1 bytes=24708744 findings=1
```
These results come from a distrust list in the binary.

Changelog: https://github.com/LargeModGames/spotatui/releases/tag/v0.49.0

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/593058
base-commit: a5bb297f3f77aff6f66d197b2ae4ca551207a20b
