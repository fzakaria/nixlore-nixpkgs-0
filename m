From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] fix inputDerivation in case of __structuredAttrs
Date: Wed, 10 Dec 2025 17:07:47 +0000
Message-ID: <469652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469652
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`package.inputDerivation` is broken when `package` sets `__structuredAttrs = true;`. You can test this with
```
$ nix-build --expr 'with import <nixpkgs> {}; (pkgs.hello.overrideAttrs { __structuredAttrs = true; }).inputDerivation'
this derivation will be built:
  /nix/store/5cg7cp1ym7zs9lzxvnqryj2s058m5gld-hello-2.12.1.drv
these 2 paths will be fetched (0.99 MiB download, 0.99 MiB unpacked):
  /nix/store/pa10z4ngm0g83kx9mssrqzz30s84vq7k-hello-2.12.1.tar.gz
  /nix/store/b8w73v17699k1zdnd31lvzzcp5f0rmni-version-check-hook
copying path '/nix/store/pa10z4ngm0g83kx9mssrqzz30s84vq7k-hello-2.12.1.tar.gz' from 'https://cache.nixos.org'...
copying path '/nix/store/b8w73v17699k1zdnd31lvzzcp5f0rmni-version-check-hook' from 'https://cache.nixos.org'...
building '/nix/store/5cg7cp1ym7zs9lzxvnqryj2s058m5gld-hello-2.12.1.drv'...
error: output '/nix/store/30kpdjhl0iy97z3lama80q93b6jgxh5y-hello-2.12.1' is not allowed to refer to the following paths:
         /nix/store/30kpdjhl0iy97z3lama80q93b6jgxh5y-hello-2.12.1
         /nix/store/b8w73v17699k1zdnd31lvzzcp5f0rmni-version-check-hook
         /nix/store/l9k32vj2aczxw62134j1x0dsh569jz2l-bash-5.2p37
         /nix/store/lfwfj17y9fpjb73nsj2m35rmkh587a0x-stdenv-linux
         /nix/store/pa10z4ngm0g83kx9mssrqzz30s84vq7k-hello-2.12.1.tar.gz
         /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
         /nix/store/vj1c3wf9c11a0qs6p3ymfvrnsdgsdcbq-source-stdenv.sh
```
There is an attempt to account for this in the implementation of `inputDerivation`, but it's broken. The issue is that it assumes setting `allowedRefrences` and `allowedRequisites` to `null` will be like not setting them at all, which is false.

It does seem to work as top-level attributes (~~though I'm honestly not sure why this works, and I couldn't get it to work in my own derivations~~[^why-works]), but in `outputChecks.out.allowedReferences`, it definitely doesn't work.

In any case, Rather than setting `allowedReferences`, `disallowedReferences`, `allowedRequisites` and `disallowedRequisites` to values that we hope **mimic** the default behaviour, we can remove those attributes to get the default behaviour.

[^why-works]: It works currently because `__ignoreNulls = true;` is added. However, this only seems to work for top-level attributes, not `outputChecks.out.foo`. I still think getting rid of the attributes entirely is the right way forward.

Related issues:
- https://github.com/NixOS/nix/pull/14688
- https://github.com/NixOS/nix/pull/14750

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/469652
base-commit: 9f629b2c4429be9276e9f6dba98dcadc933a2633
