From: "datosh" <datosh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] opkssh: init service
Date: Fri, 18 Jul 2025 21:14:33 +0000
Message-ID: <426493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426493
X-GitHub-Login: datosh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[opkssh](https://github.com/openpubkey/opkssh) is a tool which enables ssh to be used with OpenID Connect allowing SSH access to be managed via identities like alice@example.com instead of long-lived SSH keys.

A [package for opkssh](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/op/opkssh/package.nix) is already available in nixpkgs. This provides the binary which needs to be used on the client to generate a keypair, and on the server to verify the key.

The package can be used as is for client, but this service adds the required configuration files which servers need to make authorization decision decisions.

I have tested this, by creating a NixOS VM and connecting to it using `opkssh login` and then simply `ssh test@VM_IP`
```nix
{
  inputs.nixpkgs.url = "path:/home/datosh/code/nixpkgs";

  outputs = { self, nixpkgs }: {
    nixosConfigurations = {
      opkssh-test = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ({ pkgs, ... }: {
            services.openssh = {
              enable = true;
              settings = {
                PermitRootLogin = "no";
                PasswordAuthentication = true;
              };
            };

            services.opkssh = {
              enable = true;

              providers = {
                google = {
                  issuer = "https://accounts.google.com";
                  clientId = "206584157355-7cbe4s640tvm7naoludob4ut1emii7sf.apps.googleusercontent.com";
                  lifetime = "24h";
                };
              };

              authorizations = [
                {
                  user = "test";
                  principal = "datosh18@gmail.com";
                  issuer = "https://accounts.google.com";
                }
              ];
            };

            users.users.test = {
              isNormalUser = true;
              extraGroups = [ "wheel" ];
              initialPassword = "test";
            };

            system.stateVersion = "25.11";
          })
        ];
      };
    };
  };
}
```
Link to issue in opkssh repository: https://github.com/openpubkey/opkssh/issues/220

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and others READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/426493
base-commit: 3f43269131a73664386783cbe81f26961c0510be
