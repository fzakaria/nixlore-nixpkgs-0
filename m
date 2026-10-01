From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] g2o: fix build with fmt 12
Date: Thu, 01 Oct 2026 12:17:27 +0000
Message-ID: <569004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569004
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports RainerKuemmerle/g2o@18b1894778a7 as a `fetchpatch`, fixing the build against fmt 12.
`G2O_ERROR` in `SparseOptimizer::updateInitialization` has a format string with three `{}` but only
two arguments, which fmt 12 rejects at compile time:
```
g2o/core/sparse_optimizer.cpp:510:15: error: call to consteval function
'fmt::v12::fstring<long unsigned int, long unsigned int>("{}: something went wrong, size mismatch {} != {}")'
is not a constant expression
```
Upstream fixed this in May 2025, but there's no tag after 20241228, so this is a patch rather
than a version bump. g2o's only consumer in-tree is rtabmap, which fails on master for the same
reason; this came up in review of #568869 (pcl: split dev output).

## Validation

1. `g2o` and `rtabmap` build on x86_64-linux and aarch64-linux; on both, `rtabmap-console
   --version` runs, and an ldd sweep of rtabmap's `out` finds nothing missing.
2. Also built together with #568868 (vtk) and #568869 (pcl), where rtabmap builds and runs the
   same way.
3. Rebuilds are g2o and rtabmap, hence master.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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

AI disclosure: the change, the validation runs and this summary were done with Claude Code
(Claude Opus 5.5) on my behalf; the commit carries an `Assisted-by` trailer.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569004
base-commit: 636f8e65e6cdfb9ec2981dc6667991fca7fd6542
