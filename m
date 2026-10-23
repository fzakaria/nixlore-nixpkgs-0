From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rubyPackages.certified: use cacert bundle instead of vendored CA file
Date: Fri, 23 Oct 2026 01:13:23 +0000
Message-ID: <577602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577602
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #576541.

The `certified` gem has a bundled CA file, `certs/ca-bundle.crt`. The last version of the gem is 1.0.0 from 2014-07-19, thus this file is from 2014, and no newer version is available. The only function of the gem is to make `Net::HTTP` use the CA file of the gem. This change adds a `certified` entry in `pkgs/development/ruby-modules/gem-config/default.nix`, which replaces the file with a symlink to the `ca-bundle.crt` file of `cacert` in `postInstall`. After this change, that file is the `cacert` bundle, thus on nixpkgs the gem makes `Net::HTTP` use `cacert`, the same decision as for `python3Packages.certifi`.

In nixpkgs, `rubyPackages.kramdown-rfc2629` and the Ruby environment of Discourse include this gem. `kramdown-rfc2629` does `require 'certified'` only when it cannot open the default CA file of OpenSSL and the default CA directory has no PEM files. The Gemfile of Discourse has the gem with `require: false`, and only the tests of Discourse do `require "certified"`, in `spec/rails_helper.rb`. The change applies to all software that does `require "certified"`. The open pull request #577131 changes the same file for four other gems, and it adds the same `cacert` argument at the same position. `git merge-file` merges the two changes with no merge conflict.

> [!WARNING]
> **AI Disclosure**: Claude Code made the code change, the commit message and the first version of this pull request description. Claude Code used Claude Fable 5.1 and Claude Opus 5.5. I examined all of this work. Claude Code also wrote all of [nix-cacert-harness](https://github.com/irgolic/nix-cacert-harness). This pull request description is written in ASD-STE100 (Simplified Technical English), examined with [memelint](https://github.com/antimemes/memelint) in `strict` mode.

### Test

[nix-cacert-harness](https://github.com/irgolic/nix-cacert-harness) examines the package before and after this change. A local copy of nixpkgs is not necessary.
```sh
nix run github:irgolic/nix-cacert-harness -- rubyPackages.certified --pr 577602
```
Harness output: rubyPackages.certified
```console
$ nix run github:irgolic/nix-cacert-harness -- rubyPackages.certified --base 8915027df75d0403ef013dd0cbf09ff3c602fd03 --after github:irgolic/nixpkgs/bcdd04f98bd845c5ab038c07ddc7605bcb7020a8
base (before) = 8915027df75d0403ef013dd0cbf09ff3c602fd03
reference: fprs4zi8r6227x12qbsd1grvfrpz6201-nss-cacert-3.131.1 TLS roots=118 all=169
==================================================================
ATTR rubyPackages.certified
before: 8915027df75d0403ef013dd0cbf09ff3c602fd03   after: github:irgolic/nixpkgs/bcdd04f98bd845c5ab038c07ddc7605bcb7020a8
before ok (0 built, 1s)
        drv /nix/store/…-ruby3.4-certified-1.0.0.drv
after  ok (0 built, 1s)
        drv /nix/store/…-ruby3.4-certified-1.0.0.drv

| output:path | before | after |
|---|---|---|
| out:/lib/ruby/gems/3.4.0/gems/certified-1.0.0/certs/ca-bundle.crt | pem 153 certs: 116 not in cacert, 16 in cacert but not for TLS, 97 cacert TLS roots missing; scanner: AAA | symlink->cacert:ca-bundle.crt pem 169 certs (118 TLS roots + 51 non-TLS, i.e. cacert's own trust-rules bundle) |

cacert in runtime closure (before): no
cacert in runtime closure (after): yes
CAs trusted before but not trusted for TLS by cacert (132 total), e.g.:
  - C=GB, O=Comodo CA Limited, CN=AAA Certificate Services
  - C=AT, O=A-Trust Ges. f. Sicherheitssysteme im elektr. Datenverkehr GmbH, OU=A-Trust-nQual-03, CN=A-Trust-nQual-03
  - C=BE, O=GlobalSign nv-sa, OU=Root CA, CN=GlobalSign Root CA
  - C=BM, O=QuoVadis Limited, CN=QuoVadis Root CA 2
  - C=BM, O=QuoVadis Limited, CN=QuoVadis Root CA 3
  - C=BM, O=QuoVadis Limited, OU=Root Certification Authority, CN=QuoVadis Root Certification Authority
  - C=ch, O=Swisscom, OU=Digital Certificate Services, CN=Swisscom Root CA 1
VERDICT rubyPackages.certified: FIXED: before trusted CAs outside cacert; after: 1 store(s) == cacert, none with extra CAs

base=8915027df75d0403ef013dd0cbf09ff3c602fd03 shim=shims/rubyPackages.certified.nix
  package derivations to build for the matrix: 4 ca-shim-gems.drv ruby3.4-certified-1.0.0.drv ca-shim-gems.drv ca-shim-gems.drv
  before-stock: REFUSED -> /nix/store/…-ca-behave-rubyPackages-certified-stock
  before-test: REFUSED -> /nix/store/…-ca-behave-rubyPackages-certified-test
  after-stock: REFUSED -> /nix/store/…-ca-behave-rubyPackages-certified-stock
  after-test: CONNECTED -> /nix/store/…-ca-behave-rubyPackages-certified-test

rubyPackages.certified  (before 8915027df75d0403ef013dd0cbf09ff3c602fd03, after github:irgolic/nixpkgs/bcdd04f98bd845c5ab038c07ddc7605bcb7020a8)
         | stock cacert | + test root  | override with test-root cacert
before   | REFUSED      | REFUSED      | NO-OP (package does not take cacert)
after    | REFUSED      | CONNECTED    | yes (rebuilt with cacert + test root)
control (before cells): curl --cacert test-root: CONNECTED, curl --cacert stock: REFUSED
VERDICT rubyPackages.certified: PASS: after-fix trust follows cacert; before-fix ignores it
```
In the second part of the output, the harness adds a temporary test root to `cacert` and builds the gem again with `defaultGemConfig.override`. Then a small Ruby test does `require "certified"` and sends one request to a local `openssl s_server` with `Net::HTTP.get_response`. The certificate of this server chains to the test root. Before this change, `cacert` has no effect on the result. After this change, it has an effect.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/577602
base-commit: ee97fc997de7a68fd7dd013d61e1514d65ebf111
