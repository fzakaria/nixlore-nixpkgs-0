From: "fk29g" <fk29g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ratspeak: 1.0.40 -> 1.0.43, fix build, update license, allow disabling rsLXST
Date: Tue, 10 Nov 2026 22:52:28 +0000
Message-ID: <586444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586444
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **ratspeak: 1.0.40 -> 1.0.43, fix build, update license**

Link against system SQLite to fix the build failure [0].

As of v1.0.42 Ratspeak is licensed under the Reticulum license [1]. The
bundled crates lrgp-rs and rsLXST are distributed under the MIT license
[2] and a custom, non-free license [3], respectively. See NOTICE [4] in
the Ratspeak repo for details.

ZHF: https://github.com/NixOS/nixpkgs/issues/584347

[0]: https://hydra.nixos.org/build/352693839
[1]: https://github.com/ratspeak/Ratspeak/commit/d6eeaf3fb4
[2]: https://github.com/ratspeak/lrgp-rs/blob/ratspeak-v1.0.43/LICENSE
[3]: https://github.com/ratspeak/rsLXST/blob/ratspeak-v1.0.43/LICENSE
[4]: https://github.com/ratspeak/Ratspeak/blob/v1.0.43/NOTICE

- **ratspeak: allow building without rsLXST support**

---

Please carefully review the licensing changes before merging. I'm
not 100% sure rsLXST truly allows redistribution, but that's how I'd interpret
the NOTICE file (see above).

Also, shouldn't openssl always be added to buildInputs regardless of platform?
Or am I missing something?

Built successfully with rsLXST enabled and disabled on x86.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/586444
base-commit: b3d1c28c320c4759bc03f5fd319dc03c318e4122
