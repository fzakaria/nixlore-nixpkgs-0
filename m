From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgs/top-level/aliases.nix: Fix aliases introduced with lomiri-qt6
Date: Fri, 10 Jul 2026 11:58:51 +0000
Message-ID: <540308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540308
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Treated them like the `throw`s surrounding them, and forgot to add what they should be an alias to.

---

https://github.com/NixOS/nixpkgs/pull/467662#discussion_r3556792885

Never noticed, cus I set `allowAliases = false` on my systems…
```
↪ nix repl --file . --arg config '{ allowAliases = true; }'
Lix 2.95.2
Type :? for help.
Loading installable ''...
Added 27556 variables.
nix-repl> libqtdbustest
warning: 'libqtdbustest' has been renamed to 'libsForQt5.libqtdbustest'
«derivation /nix/store/zh1p4hbvqk0yv1cipzryw2am14mwng20-libqtdbustest-0.4.1.drv»

nix-repl> libqtdbusmock
warning: 'libqtdbusmock' has been renamed to 'libsForQt5.libqtdbusmock'
«derivation /nix/store/qiqj9j8dhsr1r42c6pm0az6vhhycf8nr-libqtdbusmock-0.10.0.drv»

nix-repl> qmenumodel    
warning: 'qmenumodel' has been renamed to 'libsForQt5.qmenumodel'
«derivation /nix/store/9cm7kv55hc3f6cjz1a7qqi2gxc56b1p7-qmenumodel-0.10.0.drv»
```
CC @LordGrimmauld

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/540308
base-commit: a82eae40d13051aecd29bc1ac9b782124060845b
