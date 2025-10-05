From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pkgs-lib.formats: fixups for `mkStructuredType`
Date: Sun, 05 Oct 2025 14:33:26 +0000
Message-ID: <448871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448871
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick fixup for #372501, makes the function unreachable except for in `formats.nix` for the time being (there are plans to restructure pkgs-lib later, we might re-expose it in a more sane place than `pkgs.formats` then), adds missing parameter comment.

Ensured that it still evals with nix repl:
```nix
nix-repl> (legacyPackages.x86_64-linux.formats.json { }).type
{
  _type = "option-type";
  check = «lambda check @ /nix/store/vdmlkirf3asf5j8lkhhf08x66s33hh30-source/lib/types.nix:1042:19»;
  deprecationMessage = null;
  description = "JSON value";
  descriptionClass = "conjunction";
  emptyValue = { ... };
  functor = { ... };
  getSubModules = null;
  getSubOptions = «lambda @ /nix/store/vdmlkirf3asf5j8lkhhf08x66s33hh30-source/lib/types.nix:221:25»;
  merge = «lambda merge @ /nix/store/vdmlkirf3asf5j8lkhhf08x66s33hh30-source/lib/types.nix:1044:13»;
  name = "nullOr";
  nestedTypes = { ... };
  substSubModules = «lambda substSubModules @ /nix/store/vdmlkirf3asf5j8lkhhf08x66s33hh30-source/lib/types.nix:1059:29»;
  typeMerge = «lambda defaultTypeMerge @ /nix/store/vdmlkirf3asf5j8lkhhf08x66s33hh30-source/lib/types.nix:122:10»;
}
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/448871
base-commit: 8acec8406078fa0321e3e705519b775b674fa1e4
