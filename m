From: "zmberber" <zmberber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/gitolite: add declarative configuration support
Date: Wed, 20 May 2026 19:18:55 +0000
Message-ID: <522345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522345
X-GitHub-Login: zmberber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/gitolite: add declarative configuration support

Adds `repos`, `keys`, `groups`, and `extraConfig` options to manage gitolite configuration through NixOS. When these options are used, gitolite.conf and .gitolite.rc become store symlinks and gitolite-admin.git is not created.

Also fixes shell escaping in `commonHooks` for paths containing spaces.

Adds a NixOS test exercising the declarative mode.

---

I tested this by hand, testing with keys and with different access rules, and it works without problems (at least to the extent that I did, I did try a lot)!  This adheres to the [official gitolite documentation](https://gitolite.com/gitolite/odds-and-ends.html#administering-gitolite-directly-on-the-server) as closely as I could.

I made sure to make nothing breaking.  My additions make the module usable just as before without any changes.

The idea of what I did is the following:
- As people familiar with Gitolite will know, user access rights management is done via the files in a special `conf` directory, most notably the main configuration file `conf/gitolite.conf`.
- The above mentioned `conf` directory is usually in a special dedicated Git repository `gitolite-admin`, also managed by Gitolite.
  - This is why a special bootstrapping is needed, which the nixos module already takes care of.
- The official documentation allows (at the user's/admin's risk) managing the `conf` directory without Git, located at `~/.gitolite/conf` just by editing the file manually, as one would edit any other file on the server.
- This non-Git way makes it possible to manage that file with Nix.  This is what I implemented.
  - Of course, e.g. for `conf/gitolite.conf`, I didn't just add a string type option that gets put into the Nix store verbatim, and symlink `~/.gitolite/conf/gitolite.conf` to it.  It rather gets generated via a structured Nix attrset.
  - I of course tried to find the most sensible way to do this.  I considered a lot of options, even with type checking etc., and trying to cover everything while keeping it idiomatic.  I think I came to a good solution.  I also provided many examples.
  - Ironically, from a non-Nix perspective, the standard Git way of managing things is considered less stateful than editing the configuration files just as a file.  But from the Nix perspective, managing it via Git is considered stateful, as it then not managed by Nix.

## Things done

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
  - [x] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/522345
base-commit: 916c0ff2887ccc870ee4a838ba5d8bb68324a7fd
