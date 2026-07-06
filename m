From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] feishin: add override for web version
Date: Mon, 06 Jul 2026 20:06:59 +0000
Message-ID: <539062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539062
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds an override for the `feishin` package to build only the web version, by setting `pkgs.feishin.override { webVersion = true; }`. This allows using it behind a reverse proxy to self-host Feishin as a web frontend, instead of building the full Electron package. This is inspired by how Feishin's docker container is built: <https://github.com/jeffvli/feishin/blob/development/Dockerfile> (although this one bundles Nginx). I plan to follow up with a NixOS module for Feishin Web.

I've already deployed a simplified web-only version to my server. The package def is here: <https://github.com/rharish101/nix-configs/blob/main/pkgs/feishin/default.nix>

What this does is simply package all the web files (index.html, assets/ dir) into the package root, similar to the BentoPDF package. So you can simply make your reverse proxy point to the package root, like this section from my Caddy config: <https://github.com/rharish101/nix-configs/blob/0d547c3d0bc6b855bba441ccef887ebc298753ab/modules/containers/caddy-wg-client.nix#L199-L201>
```caddy
root * ${pkgs.feishin}
try_files {path} /index.html
file_server
```
Maintainer tags: @BatteredBunny @onny @jlbribeiro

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/539062
base-commit: 31c5f936f827efbafdcd722f905e53ebfdc01635
