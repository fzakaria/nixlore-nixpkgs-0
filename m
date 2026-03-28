From: "jthulhu" <jthulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/fmd-server: create new module
Date: Sat, 28 Mar 2026 11:29:41 +0000
Message-ID: <504348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504348
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Find My Device is an android application that allows to remotely turn on GPS, and retrieve its location, among other similar features.  One of the ways to remotely contact a device that has Find My Device is to have it register on a FMD server.  One is publicly available, but there is also the option to self-host it.  The server is already packaged in nixpkgs (`fmd-server`), but until now there was no NixOS module to easily deploy it.

This PR adds a NixOS module to handle a FMD server.

The module added is not complete with respect to all the configuration options available, in the sense that an FMD server can be directly connected to an open port, or it can be served through a reverse-proxy.  Only the reverse-proxy option is implemented in this PR.  Adding the other option would be an easy addition, but I don't see the point of doing so as it's really easy to setup a reverse proxy on NixOS.

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [X] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/504348
base-commit: 6202a0f2c9345bac9e9a5a84e63fe8e967c58471
