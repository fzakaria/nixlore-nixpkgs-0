From: "OlivierNicole" <OlivierNicole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] ocamlPackages.linol: fix compatibility with yojson 3.0.0
Date: Thu, 25 Jun 2026 10:46:45 +0000
Message-ID: <535238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535238
X-GitHub-Login: OlivierNicole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

linol 0.11 vendors a jsonrpc library whose `Json.t` type definition is incompatible with yojson 3.0.0.  This patches it out of the vendored source (they are only in the type definition; nothing in linol's compiled code constructs them). It allows to remove the `ppx_yojson_conv_lib.override { yojson = yojson_2; }` workaround from `ocaml-packages.nix`.

This is good because it reduces the schism between yjson and yojson_2 reverse dependencies in the ocamlPackages set: for example, packages combining `linol-lwt` with yojson-3.0.0-dependent libraries such as Dream fail to build without this change due to the conflict. This prevents us from upgrading slipshow for instance.

Note that a fix has been submitted to linol directly at https://github.com/c-cube/linol/pull/66 so we should be able to remove it from the package definition later.

AI disclosure: I used Claude Sonnet 4.6 to diagnose the cause of the errors when trying to update the Slipshow package. The patch is AI-generated but I reviewed it and answer for it.

cc @stepbrobd @ulrikstrid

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/535238
base-commit: f5a60bda983409930b3ce5a8b858f6abcfc7eaa4
