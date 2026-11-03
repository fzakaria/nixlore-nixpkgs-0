From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Use services.locate.output as plocate's default database
Date: Tue, 03 Nov 2026 15:46:03 +0000
Message-ID: <582728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582728
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.locate.output` is only passed to the systemd unit, so a manually
run `updatedb` or `locate` still uses plocate's compiled-in default
(/var/cache/locatedb). With a custom `output`, the timer writes the database
to the configured path while `updatedb` and `locate` from a shell use a
different one.

plocate has no environment variable or config file for the database path,
and `locate` runs through a setgid security wrapper, so a script wrapper
isn't an option. This change adds a `dbPath` argument to the plocate package
(default unchanged) and makes the module override it with
`services.locate.output`.

- The default path is unchanged, so existing users see the same derivation
  and no rebuild.
- Only plocate is handled; mlocate is unchanged.
- A non-default `output` rebuilds plocate locally instead of using the
  binary cache (documented in the option description).

Tested on a NixOS VM with `services.locate.output = "/state/locatedb"`:
a bare `updatedb` writes to that path, nothing is created in /var/cache,
and `locate` as a normal user finds results with no extra configuration.

Fixes #546702

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/582728
base-commit: 4de82c08127c455b36902305828f220feb93eca8
