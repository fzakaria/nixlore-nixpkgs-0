From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.certifi: use system certificate bundle
Date: Mon, 16 Nov 2026 21:11:14 +0000
Message-ID: <589174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589174
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116211114.DKFy5ylzulYDcQ5OQsW9oPNcSBe1J7B3413CACR5C44@z>

This removes certifi's dependency on the Nix store cacert package, instead looking at the path specified in the NIX_SSL_CERT_FILE environment variable, the /etc/ssl/certs/ca-certificates.crt file, or a short list of other common system CA bundle locations.

Instead of using a patch file, the entire `core.py` file is replaced. The simplifications are safe to perform; the rewrite is modeled after [Debian's certifi patch](https://salsa.debian.org/python-team/packages/python-certifi/-/blob/debian/master/debian/patches/0001-Use-Debian-provided-etc-ssl-certs-ca-certificates.crt.patch?ref_type=heads).

This is an important step to removing the `cacert` package from nixpkgs packages' runtime closures. The currently trusted CA certificates are a property of a running system: embedding them into the derivation doesn't improve purity, it just makes it harder to be secure. Instead, the `cacert` package should be listed as a `nativeCheckInput` when needed. While #578494 is a partial solution to this problem, nixpkgs packages should not rely on an environment variable being set to not be insecure.

Related to https://github.com/NixOS/nixpkgs/issues/8247

A warning: the treewide commit is not complete - there will likely need to be follow-up fixes for other leaf packages that depend on `certifi`. The treewide commit here only covers the derivations with the most number of nixpkgs rebuilds.

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/589174
base-commit: 26bdd508d2f28e99f2230f1c50e1a0ec5170c0bb
