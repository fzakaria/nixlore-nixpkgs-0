From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] factorio: make it possible to use `impureEnvVars` for username and token
Date: Wed, 18 Feb 2026 15:23:40 +0000
Message-ID: <491792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491792
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it possible to download Factorio without needing to use overrides or exposing the values in the store.

For testing, do one of the following (Token and Username can be found on https://www.factorio.com/profile) it may require a restart:

Create an env file with the following vars:
```env
NIX_FACTORIO_USERNAME=my_factorio_username
NIX_FACTORIO_TOKEN=my_factorio_token
```
And add this to your NixOS config.
```nix
{
  systemd.services."nix-daemon".serviceConfig.EnvironmentFile = "/path/to/env/file";`
  systemd.services."nix-daemon@".serviceConfig.EnvironmentFile = "/path/to/env/file";`
}
```
Or alternatively, just add this to your NixOS config, but expose secrets in your `nix-store` and NixOS config.
```nix
{
  nix.envVars = {
    NIX_FACTORIO_USERNAME = "my_factorio_username";
    NIX_FACTORIO_TOKEN = "my_factorio_token";
  };
}
```
Or if you have the experimental feature [`configurable-impure-env`](https://nix.dev/manual/nix/2.34/development/experimental-features.html#xp-feature-configurable-impure-env) enabled, add this line to your `nix.conf` (requires the user to be in [trusted-users](https://nix.dev/manual/nix/2.34/command-ref/conf-file.html?highlight=trusted-users#conf-trusted-users))
```conf
impure-env = NIX_FACTORIO_USERNAME=my_factorio_username NIX_FACTORIO_TOKEN=my_factorio_token
```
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
​

---
GitHub: https://github.com/NixOS/nixpkgs/pull/491792
base-commit: 283b500bd2150544112f820e8f34a7b5140a95e5
