From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plan for merging coqPackages and rocqPackages.
Date: Thu, 02 Jul 2026 13:58:22 +0000
Message-ID: <537813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537813
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We discussed with @CohenCyril during [Rocq'n'share](https://proofs.swiss/rocq-n-share/2026/) about the current duplication that exists between `coqPackages` and `rocqPackages` and the confusion that results from this. Here is our assessment of the situation and our plans to make it change.

cc @NixOS/coq @proux01 @stepbrobd 

Current situation:

- The current logic is based on the idea that packages which do not need the compatibility binaries should be in `rocqPackages` (currently, there are not many of them), and those that need the compatibility binaries should be in `coqPackages`. This idea is directly inspired by how packages are managed in the official opam repository (`rocq-` vs `coq-` packages). However, while in opam this distinction is justified because as soon as you have `coq` in your transitive dependencies, you pollute your own environment with the compatibility binaries, this is not the case with Nix, where you don't get them unless you directly depend on them. Therefore, this separation in two package sets is not really justified, and it additionally creates confusion.
- Furthermore, the way it was implemented is with a lot of code duplication, which makes maintenance difficult and can easily create divergence. E.g., a `coq.withPackages` function was introduced in `coqPackages`, but it doesn't exist in `rocqPackages`.

Proposed solution: stop the separation in different attribute sets and stop the code duplication. In particular:

- `coqPackages` should just be an alias for `rocqPackages` for Rocq >= 9, but with a deprecation warning.
- To avoid code duplication, `mkCoqDerivation` should be an alias for `rocqPackages` which just sets an argument to enable the compatibility binaries (and may put `coq-` instead of `rocq-` in the package full name). This argument is part of the attribute sets passed to `mkRocqDerivation` and it can also be used to conditionally build with Coq or Rocq depending on the version (similar to what is supported for Dune).
- To avoid code duplication, every derivation should be defined in `rocq-modules/` (even if they are not compatible with Rocq >= 9).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/537813
