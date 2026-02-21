From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/guix: refactor substituters options
Date: Sat, 21 Feb 2026 10:48:12 +0000
Message-ID: <492722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492722
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!note]
> large diff because of indentation

Originally, the only way to extend the lists of substituters was to reference the default values:
```nix
options.services.guix.substituters.urls.default ++ [
  "https://guix.example.com"
  "https://guix.example.org"
]
```
I don't like how clunky it is, so I propose this change: default lists are defined in this module's `config` section, so that they have the same priority as the user-defined ones.

Before:
```nix
nix-repl> :p (nixos {services.guix={enable=true;substituters={urls=["https://substitutes.nonguix.org"];authorizedKeys=[./nonguix.pub];};};}).config.services.guix.substituters
{
  authorizedKeys = [ /home/acid/.local/src/nixpkgs/nonguix.pub ];
  urls = [ "https://substitutes.nonguix.org" ];
}
```
After:
```nix
nix-repl> :p (nixos {services.guix={enable=true;substituters={urls=["https://substitutes.nonguix.org"];authorizedKeys=[./nonguix.pub];};};}).config.services.guix.substituters
{
  authorizedKeys = [
    /home/acid/.local/src/nixpkgs/nonguix.pub
    "/nix/store/kaq6n7gqx27bz8j2r2mpnwrjp7xizlyc-guix-1.5.0/share/guix/ci.guix.gnu.org.pub"
    "/nix/store/kaq6n7gqx27bz8j2r2mpnwrjp7xizlyc-guix-1.5.0/share/guix/bordeaux.guix.gnu.org.pub"
    "/nix/store/kaq6n7gqx27bz8j2r2mpnwrjp7xizlyc-guix-1.5.0/share/guix/berlin.guix.gnu.org.pub"
  ];
  urls = [
    "https://substitutes.nonguix.org"
    "https://ci.guix.gnu.org"
    "https://bordeaux.guix.gnu.org"
    "https://berlin.guix.gnu.org"
  ];
}
```
Pros:
- less clunky if you want to add your own entries
- just listing extra entries now does not overrides the defaults

Cons:
- ~~breaking change: if you relied on using `options...default`, you'll actually override those~~ irrelevant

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
  - [x] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the new LLM policy (specifically: entirely human-made)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/492722
base-commit: 634b78fa320364a8fab08fb81e51aaec595dccaf
