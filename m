From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] postgresqlPackages.documentdb{,_distributed}: init at 0.108-0-unstable-2025-08-27
Date: Sun, 24 Aug 2025 20:15:35 +0000
Message-ID: <436566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436566
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- `intelrdfpmath`: init at 2.0U3
- `postgresqlPackages.documentdb`: init at 0.106-0-unstable-2025-08-24
- `postgres`: fix `postgresqlWithPackages` loading in `postgresqlTestExtension`

related to #436486

Draft because:

* `intelrdfpmath`
  * Want input on:
    * Package name
    * Package version
    * Other patches to potentially adopt same as [debian](https://sources.debian.org/src/intelrdfpmath/2.0u3-1/debian/patches)
  * Doesn't run the checks in the `TESTS` dir, any suggestions for a good way to point to another `makefile`. Is it as simple as `preCheck` `cd ../TESTS`?
* `postgresqlPackages.documentdb`
  * Some help getting the final assert in the test to work would be ideal, if not just the raw `sql` should be enough
  * Anything needed to define "required other extensions"?
  * Thoughts on using latest commit. Could maybe try and cherry pick commits we need off tag...
  * Need to ask upstream which versions of postgresql they support
* `postgresqlWithPackages` tweak
  * I just made the change so the tests would work. On current master all tests using `postgresqlTestExtension` seem to be broken.
    * cc: @NixOS/postgres
  * I'm open to any other method which mean `initdb` etc show up in the `PATH`
    * (error below)
```
/nix/store/1shr16l4v98qqiv196r9i9pjwzrsnhd0-postgresql-test-hook/nix-support/setup-hook: line 52: type: initdb: not found
initdb not found. Did you add postgresql to the nativeCheckInputs?
```
---

- Built on platform:
  - [X] x86_64-linux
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
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/436566
base-commit: f4b0058cc67577087d4c9381bb21bc9314b38230
