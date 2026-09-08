From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] nixos/nixos-containers: fix flake container eval
Date: Tue, 08 Sep 2026 11:16:14 +0000
Message-ID: <561227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561227
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR fixes two sets of problems:

1. Mutable containers did not eval; see https://github.com/NixOS/nixpkgs/pull/553728#issuecomment-5578753796
2. The assertions were not accurate
    - Socket availability requires both options on the host
    - Tests the assumption behind the assertion logic by introducing test `containers-imperative-no-daemon`: Nix is required, but a daemon is not.
    - Report proper assertions, not an error wrapped in a brief but obscure error

(1) tested by building:
```bash
nix build -f example.nix --debugger --ignore-try
```
`example.nix`
```nix
let
  module = { lib, config, ... }: {
    containers.blahaj-bot = {
      autoStart = true;

      bindMounts = {
        "/var/lib/ferretdb" = {
          hostPath = "/data/blahaj-bot/db";
          isReadOnly = false;
        };

        "/etc/blahaj-bot/config" = {
          hostPath = "/run/agenix/blahaj-bot-config";
          isReadOnly = true;
        };
      };

      flake = "https://git.robotcowgirl.farm/transgwender/blahaj-bot/archive/main.tar.gz";
    };
  };
in
with import ./. { }; # living on the edge
(nixos {
  imports = [ module ];
  boot.loader.grub.enable = false;
  fileSystems."/".fsType = "a";
  fileSystems."/".device = "a";
}).toplevel
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/561227
base-commit: b185ed2be269a4643ae616e7823adc7e1142253f
