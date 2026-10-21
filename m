From: "kallisti-dev" <kallisti-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] amtterm: 1.7-1-unstable-2023-10-27 -> 1.8, support Darwin
Date: Wed, 21 Oct 2026 13:13:51 +0000
Message-ID: <576828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576828
X-GitHub-Login: kallisti-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates amtterm to 1.8 and adds Darwin support.

Diff: https://gitlab.com/kraxel/amtterm/-/compare/ed5da502cbb150982ad982211ad9475414b8689a...amtterm-1.8-1

Changes:

- The build uses Meson instead of make, and GnuTLS instead of OpenSSL.
- `amtterm` and `amtider` now connect with TLS on port 16995 by default. `-P` connects without TLS on port 16994, as before, for AMT that doesn't have TLS configured. This is in the release notes.
- `amttool` no longer verifies HTTPS certificates ([4d125be](https://gitlab.com/kraxel/amtterm/-/commit/4d125be9)). Also in the release notes.
- Upstream fixed the macOS build: amtider uses kqueue where signalfd isn't available. gamt stays Linux-only because it uses GTK's X11 backend.

The source now comes from GitLab, where upstream develops: https://gitlab.com/kraxel/amtterm. The GitHub repository describes itself as a mirror, and the tarball hash is unchanged.

There is a regression in amtterm 1.8 that breaks all non-TLS connections, and makes `gamt` completely unable to connect. I have patched these bugs in [kraxel/amtterm!3](https://gitlab.com/kraxel/amtterm/-/merge_requests/3), which is included as patches in the package, fetched by commit until it's merged.

Testing:

- `amtterm -P` from the aarch64-darwin build opened a serial-over-LAN session to an HP EliteDesk 800 G8 (AMT 15, no TLS configured) and reached its login prompt.
- `amtterm`, `amtider`, `amttool` and `gamt` build on x86_64-linux and aarch64-linux.
- gamt, built on Debian from the same source and patches, connected to the same machine. With `-C` it now uses TLS on port 16995 and rejects a certificate the CA doesn't match.

Disclosure: The description and the last two commits were partly written with Claude Code (Claude Opus 5.5). I reviewed and tested them.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/576828
base-commit: 63c666f716314be48307f27d77e25d2dbac9e517
