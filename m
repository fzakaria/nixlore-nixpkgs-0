From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv/check-meta: mention `allowUnfreePackages` in help text
Date: Thu, 30 Jul 2026 11:32:30 +0000
Message-ID: <547375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547375
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using an unfree package, the current error message mentions both `allowUnfree` and `allowUnfreePredicate`, but does not demonstrate `allowUnfreePackages` at all; in fact, `allowUnfreePredicate` is used to basically reimplement `allowUnfreePackages`, which is even more confusing.

This change adds a mention of `allowUnfreePackages` to that error message, and takes the opportunity to change the `allowUnfreePredicate` example into something more powerful:

Example output
```
$ nix-build -A firefox-bin
  error: Refusing to evaluate package 'firefox-bin-153.0.1' in /home/courvoie/nixpkgs/pkgs/applications/networking/browsers/firefox/wrapper.nix:598 because it has an unfree license (‘firefox’)
  a) To temporarily allow unfree packages, you can use an environment variable
    for a single invocation of the nix tools.

      $ export NIXPKGS_ALLOW_UNFREE=1

    Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
          then pass `--impure` in order to allow use of environment variables.

  b) For `nixos-rebuild` you can set
    { nixpkgs.config.allowUnfree = true; }
  in configuration.nix to override this.

  Alternatively, you can specify a list of individual packages to allow:
    { nixpkgs.config.allowUnfreePackages = [ "firefox-bin" ]; }

  To get more control, you can configure a predicate to allow specific packages:
    { nixpkgs.config.allowUnfreePredicate = pkg:
        lib.hasPrefix "firefox" (lib.getName pkg)
    }

  Note: Setting `allowUnfreePredicate` will overwrite any changes to `allowUnfreePackages`.

  c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
    { allowUnfree = true; }
  to ~/.config/nixpkgs/config.nix.
```
(note: uh, i never noticed how the (a) is aligned completely differently to (b) and (c), but now i'm not gonna be able to unsee it... maybe we need a `indent`/`dedent` function in nixpkgs?)

(unfortunately, the other `remediate_predicate` user is for non-source packages, but there is no `allowNonSourcePackages`; adding one is out-of-scope of this PR (and not my decision to make, although it'd make sense to me) so i just created a *separate* `remediate_list_or_predicate`. if non-source ever gets a *Packages counterpart then removing `remediate_predicate` would make sense to me as it would then encourage future similar options to provide the whole bool/list/function trio.)

## Things done

These are not really applicable, I hope the example output above serves as an appropriate test.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/547375
base-commit: 46be33861cb758a93aac10d95195309e8ba98c65
