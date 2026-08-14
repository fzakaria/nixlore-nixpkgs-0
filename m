From: "MopigamesYT" <MopigamesYT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mlos-host-utils: init at 0.1.3
Date: Fri, 14 Aug 2026 13:45:30 +0000
Message-ID: <552654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552654
X-GitHub-Login: MopigamesYT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New package: `mlos-host-utils`, the host PC half of USB passthrough for
[Moonlight OS](https://github.com/MopigamesYT/moonlight-os).

Moonlight OS is a thin-client OS for game streaming. It tells the machine you
actually stream from which USB devices are plugged into the client — a racing
wheel, a HOTAS, a licence dongle — and this agent attaches them over USB/IP so
they appear on the host. One static Go binary, standard library only, so
`vendorHash = null`.

I am the upstream author.

Note on NixOS: the binary has an imperative `install` subcommand meant for
other distributions, which installs a usbip package and writes a unit into
`/etc/systemd/system`. It detects NixOS and refuses rather than doing half of
that; the `meta.longDescription` says so, and a NixOS module lives in the
upstream flake for now.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].

`nixpkgs-review rev HEAD`: 1 package added, 1 package built, no other packages impacted.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

The package expression and the maintainer entry were written with Claude Code
(claude-opus-5), disclosed with an `Assisted-by:` trailer on the commit and
here for this summary. I reviewed both, built the package, and ran the binary.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/552654
base-commit: 064fdfd13f2b6614c776674e6007bbc9474c48c6
