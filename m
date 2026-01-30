From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/n8n: package n8n runners and enable them in the module
Date: Fri, 30 Jan 2026 10:32:47 +0000
Message-ID: <485285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485285
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, I'm deploying the task runners as a [docker container](https://github.com/sweenu/nixfiles/blob/fff371070fa7ffec205f286f67ca5a26d0de181f/hosts/najdorf/n8n.nix#L33). This PR allows deploying them easily from the module, which eases the deployment for newcomers, especially since the upgrade to n8n 2.x.x.

@gepbird I have no issues with the module parts, but I'm not a great packager, and especially of node packages. I used Claude to help me out. But I'm sure we can improve the situation. I'll let you tell me how. At least, it's working so far.

### Testing
Here's what I used to test locally (container.nix):
```nix
let
  nixpkgsPath = "/home/sweenu/repos/nixpkgs";
  modulePath = "services/misc/n8n.nix";
  localPkgs = import nixpkgsPath { config.allowUnfree = true; };
in
{
  nixpkgs.pkgs = localPkgs;
  disabledModules = [ modulePath ];
  imports = [ "${nixpkgsPath}/nixos/modules/${modulePath}" ];

  system.stateVersion = "26.05";

  services.n8n = {
    enable = true;
    environment = {
      N8N_RUNNERS_AUTH_TOKEN_FILE = localPkgs.writeTextFile {
        name = "authToken";
        text = "token";
      };
    };
    taskRunners = {
      enable = true;
    };
  };
}
```
```bash
sudo nixos-container destroy n8n
sudo nixos-container create n8n --config-file container.nix --use-host-network
sudo nixos-container start n8n
sudo journalctl -M n8n -f
```
The code nodes worked fine. No errors or warnings.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/485285
base-commit: 4dd7177b0e26255cb1960c2794fe7e8bc42f4093
