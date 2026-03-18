From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] shairport-sync: fix configure flags, improve service definition
Date: Wed, 18 Mar 2026 11:45:39 +0000
Message-ID: <500999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500999
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

shairport-sync upstream renamed the `--with-` configure flags for pulseaudio and pipewire. This PR reflects that change. (Annoyingly, using the old, now unknown flags didn't cause a compile error, merely a warning.)

Additionally, it also make sure configuration reloading on config changes works properly by passing the config file as a service command line argument instead of merely placing it in `/etc`.

I do have a few other doubts too, but haven't done anything about them:

 * Should `services.shairport-sync.enable` really put the executable in the system path? I don't see that it provides any kind of cli client functionality besides the service.
 * Is it really worth keeping the `shairport-sync-airplay2` alias around? Running that requires `nqptp`, but that currently doesn't have a service module. There is a handful of users with [public configs](https://github.com/search?q=shairport-sync-airplay2%20path%3A*.nix&type=code).

 ---

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/500999
base-commit: bd2a4fe848852cafdf91feaaed9af767b5b6eda3
