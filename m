From: "rudenkornk" <rudenkornk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libp11: set p11-kit proxy as default PKCS#11 module
Date: Sat, 08 Aug 2026 23:54:15 +0000
Message-ID: <550646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550646
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libp11` is currently built without a default PKCS#11 module. That makes the
pkcs11 engine and provider unusable unless the application passes a module path
explicitly, which most don't — for example `wpa_supplicant` doing EAP-TLS with a
client certificate on a smartcard or TPM has to be rebuilt with
`CONFIG_PKCS11_MODULE_PATH` pointing at one specific module.

Upstream's default is the p11-kit proxy, which is skipped only when p11-kit is
not found at configure time — which is what happens in our sandbox. This sets it
explicitly, so the engine and provider load whatever modules are registered
system-wide via p11-kit instead of nothing.

No new runtime dependency in practice: p11-kit is already in the closure of
most systems using this, and the proxy loads zero modules when none are
registered, so behaviour for existing users is unchanged unless they have a
PKCS#11 module registered — in which case it starts working.

Adds `passthru.tests.default-pkcs11-module`, which checks that the path is baked
into both `pkcs11.so` and `pkcs11prov.so`, that the engine loads, and that
loading a key fails with "Could not find private key" (proxy loaded, no tokens)
rather than "Unable to load PKCS#11 module".

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/550646
base-commit: aebdf13a3a1290370158b60ff01276c2b7e83ccc
