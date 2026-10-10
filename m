From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] buildPythonPackage: add pythonEnv passthru test
Date: Sat, 10 Oct 2026 17:34:02 +0000
Message-ID: <572557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572557
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context: this is triggered by https://github.com/NixOS/nixpkgs/pull/572522

The existing build time install checks do not cover a scenario where we build full python environment, which would catch file collisions.

This change adds a new passthru test that does it for modules. It also migrates existing packages where .tests pointed to a derivation to point to an attrset. (Out of tree derivations will get a warning.)

Note: we could expand the test to do module imports. But not all modules can be safely imported in a sandbox.

To confirm all current python modules migrated to the new attrset expectation (generated with Codex):
```nix
$ nix-instantiate --eval --strict --json --expr '
builtins.listToAttrs (map (system:
  let
    pkgs = import ./. {
      inherit system;
      config = {
        allowAliases = false;
        allowUnfree = true;
      };
    };
    ps = pkgs.python3Packages;
    results = map (name: {
      inherit name;
      result = builtins.tryEval (
        let p = ps.${name};
        in pkgs.lib.isDerivation p
          && pkgs.lib.isDerivation (p.tests or {})
      );
    }) (builtins.attrNames ps);
  in {
    name = system;
    value = {
      hits = map (r: r.name)
        (builtins.filter (r: r.result.success && r.result.value) results);
      failed = map (r: r.name)
        (builtins.filter (r: !r.result.success) results);
    };
  }
) [ "x86_64-linux" "aarch64-darwin" ])
'
{"aarch64-darwin":{"failed":[],"hits":[]},"x86_64-linux":{"failed":[],"hits":[]}}
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/572557
base-commit: c9887e2d3ce4b793de12c97a3ade301a8e8c9315
