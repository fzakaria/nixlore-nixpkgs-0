From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] elmPackages.{elm,elm-test}: 0.19.2 -> 0.19.3
Date: Sat, 14 Nov 2026 21:30:47 +0000
Message-ID: <588358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588358
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


```
elmPackages: fix mistaken path to root in update script
    
the update script already has a '-I nixpkgs=../../../..' on the
previous line.  it's not obvious how nix-shell would interpret this
argument, but it seems likely that it's causing the entire nixpkgs
clone to be copied into the nix store.
    
at any rate, the update script seems to work fine without it.
```
```
elmPackages.{elm,elm-test}: 0.19.2 -> 0.19.3
    
the elm update was produced by updating and then running update.sh.
    
the update script overwrote the addition of passthru.tests, the
ansi-terminal patch, and the description; those were preserved via
'git add -p'.
    
the new registry.dat was downloaded by the official elm binary.
```
```
prometheus-alertmanager: update for elm 0.19.3
```
## Things done

--------- Report for 'x86_64-linux' ---------
6 packages failed to build:
elm-land elmPackages.elm-verify-examples elmPackages.elm-xref elmPackages.elm-test-rs elmPackages.elm-doc-preview elmPackages.elm-graphql

4 packages built:
elmPackages.elm-test prometheus-alertmanager elmPackages.elm prometheus-xmpp-alerts

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588358
base-commit: a02620cda92b6c5f92decfda5fd5d72a5b9f5b0e
