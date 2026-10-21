From: "mimame" <mimame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cytoscape: fix JavaFX/OpenCL errors and runtime state on read-only store
Date: Wed, 21 Oct 2026 16:46:13 +0000
Message-ID: <576918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576918
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cytoscape's bundled JavaFX self-extracts natives to `~/.openjfx` at run time (where `autoPatchelfHook` can't reach them), so the GUI fails with `libglassgtk3.so: libgthread-2.0.so.0: cannot open shared object file` and the OpenCL plugin throws at every start. The fix exposes the required libs (derived via `ldd` of the extracted `.so`s) on `LD_LIBRARY_PATH` plus `ocl-icd`.

A second patch moves karaf's instance file and the vmoptions lookup out of the read-only store into `$HOME` (heap was silently pinned at 1550M before). Same two bugs are patched in the Arch AUR package (a821, 2024), independently.

Second commit is routine modernization. Clean startup console, working JavaFX panels and OpenCL verified on `./result/bin/cytoscape`.


### AI disclosure

Code and text in this PR were drafted with an AI assistant (opencode, qwen3.8-flash), disclosed via `Assisted-by:` commit trailers per the automation policy. All changes were reviewed, built, and runtime-tested by me.


## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy] — drafted with an AI assistant
  (opencode, qwen3.8-flash), `Assisted-by:` trailers in both commits, all
  changes built and runtime-tested by me.
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. (report to follow)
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576918
base-commit: f8bdf9a8f9433030951d76068c3c6bbd35016214
