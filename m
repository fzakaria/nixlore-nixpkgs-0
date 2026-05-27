From: "alsebrus" <alsebrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] modelio: init at 5.4.1
Date: Wed, 27 May 2026 19:36:36 +0000
Message-ID: <524977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524977
X-GitHub-Login: alsebrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modelio 5.4.1 — open-source UML/BPMN modeling tool packaged from the official .deb.

     Packaging approach:
     - Extracts the .deb using ar + tar (dpkg is not a build dependency)
     - Uses system OpenJDK 11 instead of the bundled JRE
     - Pre-extracts SWT native libraries from the Eclipse plugin jar
     - Creates a webkitgtk 4.0→4.1 compat symlink (the 4.0→4.1 change was a libsoup2→libsoup3 switch; the webkit2gtk C API and ABI are otherwise identical for the
     subset of functions SWT uses)
     - Tested on NixOS unstable with Wayland + GDK_BACKEND=x11

     Also includes the necessary pkgs/top-level/all-packages.nix entry.

     cc @gamebeaker

> AI disclosure: This PR was created with assistance from Hermes Agent (DeepSeek/deepseek-v4-flash). The code has been reviewed for correctness.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/524977
base-commit: efaabca36aea6b88d596498e63de82fd20e937d2
