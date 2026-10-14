From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.{cuda-bindings,cuda-core,cuda-pathfinder}: normalise .git_archival.txt for stable hashes
Date: Wed, 14 Oct 2026 00:00:58 +0000
Message-ID: <573827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573827
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NVIDIA/cuda-python marks `.git_archival.txt` as `export-subst`, so GitHub fills it in when it generates the tag tarball. Its `ref-names: $Format:%D$` line lists every ref that points at the tagged commit, including branches and `refs/pull/*/head`. When one of those refs appears or moves on, the tarball changes and so does the NAR hash, even though the tag stays put. This is the same problem as #84312 (see also `pikepdf` and `numba`).

This is what broke `cuda-bindings` 13.4.3. `v13.4.3` still points at 972ee3b, but the tarball now has `ref-names: tag: v13.4.3, refs/pull/2937/head`. #573779 (since merged) updated the hash to match the tarball's current contents, which will break again the next time the refs pointing at the tag change; this PR replaces it with the hash of the normalised source, which stays stable.

Fix: each fetcher gets a `postFetch` that rewrites the line to `ref-names: tag: <tag>`, and the build fails if that line is missing. `node` and `node-date` come from the commit itself, so they stay. setuptools-scm still parses the file to the right version (and our builds use `SETUPTOOLS_SCM_PRETEND_VERSION` anyway).

Hash changes:
- `cuda-bindings` 13.4.3: fixed (the old hash no longer matches upstream)
- `cuda-bindings` 13.2.0: changed (its tarball also listed `tag: cuda-pathfinder-v1.4.2`)
- `cuda-bindings` 12.9.7, 13.3.1, `cuda-core` 1.0.1, `cuda-pathfinder` 1.8.3: unchanged (their tarballs list only the tag today), but now protected against future drift
- `cuda-bindings` 13.0.3, 13.1.1: unchanged. Their trees have no `.git_archival.txt`, so the `postFetch` is a guarded no-op.

Testing (aarch64-linux, GB10, `cudaSupport = true`):
- All eight sources (six `cuda-bindings` versions, `cuda-core`, `cuda-pathfinder`) were fetched with `--rebuild` and match the hashes in this PR.
- On each normalised source with `.git_archival.txt`, I ran `python -m setuptools_scm` in the subpackage dir without the pretend version. It gave 12.9.7, 13.2.0, 13.3.1, 13.4.3, 1.0.1 and 1.8.3, matching each package's `tag_regex` and `git_describe_command`.
- Built `python3Packages.cuda-bindings` (13.4.3, default), `cuda-bindings` with `cudaPackages_13_2`, `cuda-core` and `cuda-pathfinder`. `pythonImportsCheck` passed, and both the dist-info `Version:` and `_version.py` show the expected versions.
- GPU tests (`gpuCheck`) were not run.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573827
base-commit: 004f0f906834116473f6872b74181cd6bbb8598e
