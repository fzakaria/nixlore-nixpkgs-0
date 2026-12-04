From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/acme: introduce accountKeyType option, change default keyType to ec384
Date: Fri, 04 Dec 2026 09:52:22 +0000
Message-ID: <597441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597441
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**account systemd service introduction + accountKeyType introduction**

The goal of this change is to uncouple the keyType used for certificate
creation and the one used for account creation.
This is also the preperation for introducing a way to change the key of
an account without changing the account id/url using the `keyChange` API.

`lego run` doesn't support specifying the account key type, so we need to
use the `lego accounts register` tool for this.

This change simplifies the account handling generally: rather than having
a systemd target unit which orchestrates the cert order-renew units, so
that per account only one runs, we have a dedicated systemd serivce unit
per account with relations to the cert order-renew units.

**keyType default change**

Let's Encrypt uses P-384 as root and intermediate certifiactes, ZeroSSL
as the other free ACME provider also seems to support this.

It's not fully clear, but specutatively P-256 is (far) less secure than
currently believed[^1][^2][^3]. Moving to P-384 is also recommened by
Let's Encrypt[^4]. Google announced that Chrome will stop trusting CA
keys using P-256.
This also justifies the more slower and more CPU intensive nature of
P-384.

This reverts the change https://github.com/NixOS/nixpkgs/pull/83121 made
content-wise.

[^1]: https://www.nsa.gov/Press-Room/Press-Releases-Statements/Press-Release-View/Article/4662430/nsa-advises-immediate-transition-to-post-quantum-cryptography-to-protect-nation/
[^2]: https://words.filippo.io/nsa-advisory/
[^3]: https://www.schneier.com/blog/archives/2026/12/nsa-urging-transition-to-post-quantum-cryptography.html
[^4]: https://letsencrypt.org/2026/12/03/crypto-algorithms

---

There is more detailed reasoning in the commit messages.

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
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/597441
base-commit: 9fe2d19b478f115774cf10d163bec6aa17c3378e
