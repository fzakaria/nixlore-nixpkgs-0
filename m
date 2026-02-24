From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] runescape: drop
Date: Tue, 24 Feb 2026 12:35:45 +0000
Message-ID: <493649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493649
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `runescape` package is currently broken and requires significant maintenance. Key issues include:
- **Broken Build**: Requires dependency fixes; the upstream URL for the current version (out-of-date) is no longer active.
- **Security**: Depends on EOL insecure dependencies, such as OpenSSL 1.1 (https://github.com/NixOS/nixpkgs/issues/269713) and GTK 2 (https://github.com/NixOS/nixpkgs/issues/410814).
- **Maintenance Gap**: The package has seen minimal activity, with the last updates in [August 2025](https://github.com/NixOS/nixpkgs/pull/435319) by myself and [January 2023](https://github.com/NixOS/nixpkgs/pull/213599) by the previous solo maintainer. It is currently without a maintainer.
- **Incompatibility**: Most users have migrated to Jagex Accounts, which are incompatible with this client. Users now require the official Jagex Launcher (not available on linux) or community alternatives like `bolt-launcher`.

As I no longer use the package and cannot provide the necessary updates, I suggest removal unless there is interest from a new maintainer.
```
$ NIXPKGS_ALLOW_UNFREE=1 NIXPKGS_ALLOW_INSECURE=1 nix-build -A runescape
    error: 'runescape' was removed due to a lack of maintenance, insecure dependencies, and incompatibility with Jagex accounts. Please consider using 'bolt-launcher' instead.
```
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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/493649
base-commit: 89bb5c5da7a857869cc88ef9b856bffdff8af264
