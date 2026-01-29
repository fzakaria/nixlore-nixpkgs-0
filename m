From: "mbr" <mbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openssl_1_1: fix build after 3.0.19 patch update
Date: Thu, 29 Jan 2026 13:55:53 +0000
Message-ID: <485055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485055
X-GitHub-Login: mbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The security update for OpenSSL 3.0.19 (d1cc6bdd) updated use-etc-ssl-certs.patch to match the new formatting in 3.0.19, which removed whitespace from preprocessor directives.

## Things done

Restored working `openssl_1_1` that broke due to whitespace changes in patch. The patches are unchanged from the original ones (same blob hash), just in a different folder and no longer shared between OpenSSL 1.1 and 3.0.

Fails:

```
env NIXPKGS_ALLOW_INSECURE=1 nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz -p openssl_1_1
```

Works (Tested on Linux and Mac OS):

```
env NIXPKGS_ALLOW_INSECURE=1 nix-shell -I nixpkgs=https://github.com/mbr/nixpkgs/archive/openssl_1_1-fix-master.tar.gz -p openssl_1_1
```

Closes #485027.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/485055
base-commit: e9dd4a0a603081bc77beda88510f873671d38859
