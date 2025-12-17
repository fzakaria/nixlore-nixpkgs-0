From: "non-bin" <non-bin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/homepage-dashboard: Allow multiple environmentFiles
Date: Wed, 17 Dec 2025 05:31:01 +0000
Message-ID: <471565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471565
X-GitHub-Login: non-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Systemd supports passing a list to serviceConfig.EnvironmentFile to use multiple environment files, this is useful to have a separate secret file for each services listed on homepage, instead of one monolithic file.

This way homepage can be enabled and configured in one file, then the homepage.services definitions and environmentFile definitions can go in separate files and dynamically included with the services they point to. eg:
```nix
# main.nix
{ ... }:
{
  imports = [
    ./homepage.nix
    ./service1.nix
    # service2.nix is not imported so it doesn't show up in homepage, and it's secrets aren't passed either
  ];
}
```
```nix
# homepage.nix
{ ... }:
{
  services.homepage-dashboard = {
    enable = true;
    openFirewall = true;
  };
}
```
```nix
# service1.nix
{ config, ... }:
{
  age.secrets.service1.rekeyFile = ./service1.age;
  services.homepage-dashboard = {
    environmentFiles = [ config.age.secrets.service1.path ];
    services = [
      {
        "Stuff" = [
          {
            "service1" = {
              href = "/service1";
              widget = {
                type = "service1";
                url = "http://localhost:1234";
                key = "{{HOMEPAGE_VAR_SERVICE1_APIKEY}}";
              };
            };
          }
        ];
      }
    ];
  };
}
```
```nix
{ config, ... }:
{
  age.secrets.service2.rekeyFile = ./service2.age;
  services.homepage-dashboard = {
    environmentFiles = [ config.age.secrets.service2.path ];
    services = [
      {
        "Things" = [
          {
            "service2" = {
              href = "/service2";
              widget = {
                type = "service2";
                url = "http://localhost:5678";
                key = "{{HOMEPAGE_VAR_SERVICE2_APIKEY}}";
              };
            };
          }
        ];
      }
    ];
  };
}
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

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/471565
base-commit: 80e4adbcf8992d3fd27ad4964fbb84907f9478b0
