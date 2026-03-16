From: "bcyran" <bcyran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] crowdsec-firewall-bouncer: fix "error while reading yaml file"
Date: Mon, 16 Mar 2026 21:12:12 +0000
Message-ID: <500515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500515
X-GitHub-Login: bcyran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts 84fa356 which introduced a regression. Not using a wrapper script results in `cscli` trying to use a default config in `/etc/crowdsec/config.yaml` and fail.
```
mar 16 21:53:56 vps crowdsec-firewall-bouncer-register-start[3659707]: Error: while reading yaml file: open /etc/crowdsec/config.yaml: no such file or directory
mar 16 21:53:56 vps crowdsec-firewall-bouncer-register-start[3659718]: Error: while reading yaml file: open /etc/crowdsec/config.yaml: no such file or directory
```
In https://github.com/NixOS/nixpkgs/pull/476312 @nicomem said:

> I referenced the cscli in /run/current-system/sw/bin to use the wrapper that the crowdsec module creates ([see here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/security/crowdsec.nix#L511)).
> But in our case, we need nothing that the wrapper does, so directly using the package's cscli seems indeed better 👍

but that doesn't seem to be true.

FYI @gaelj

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
GitHub: https://github.com/NixOS/nixpkgs/pull/500515
base-commit: 3e595fdcb869ab3c0c52b56b8e3721ca8f7e8664
