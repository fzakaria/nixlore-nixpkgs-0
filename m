From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] replaceDependencies: only resolve newDependency if drv depends on it
Date: Thu, 22 Oct 2026 10:20:45 +0000
Message-ID: <577272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577272
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done
I've flipped the if statements in `relevantReplacements`, so that `newDependency` only gets evaluated if it its `oldDependency` is used in the drv it should be replaced in.

I've made a simple example, that demonstrates this (I just change `<nixpkgs>` to my checked out PR):
```nix
let
  pkgs = import <nixpkgs> { };

  args = {
    drv = pkgs.hello;
    replacements = [
      {
        oldDependency = pkgs.gitlab;
        newDependency = throw "newDependency was evaluated";
      }
    ];
  };
in
pkgs.replaceDependencies args
```
Current implementation
```console
$ nix-build test.nix
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at /tmp/test-replace/test.nix:14:1:
           13| in
           14| pkgs.replaceDependencies args
             | ^
           15|

       … while evaluating an expression to select '"${...}"' on it
         at /nix/store/75q04r54703hrsz1nkbi0ywqbwv83v85-cgaycpgdndxxfhm6kazy3bq1fxjfafjl-pkgs-unstable-patched/pkgs/build-support/replace-dependencies.nix:199:1:
          198| in
          199| rewriteMemo.${realisation drv}
             | ^
          200|

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: newDependency was evaluated
```
PR implementation
```console
$ nix-build test.nix
warning: replaceDependencies: /nix/store/pa6rydwgjxxmmvdxap7qk9c85h8jbimy-hello-2.12.3 does not depend on /nix/store/0ds7i6xn3ckmzxcm05fq1yjf18rgi9r0-gitlab-19.5.1, so it will not be replaced
/nix/store/pa6rydwgjxxmmvdxap7qk9c85h8jbimy-hello-2.12.3
```
I'm quite certain that this shouldn't break anything, as both checks are still in place.
The only thing that would change, is if some system has a lot of `oldDependency == newDependency`, where they would now have to check the slower branch first.

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577272
base-commit: fc70ae0ba2aa0a00994928a6c937c3a8bf9f11a0
