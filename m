From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sage: tolerate read-only store in rich output doctests
Date: Thu, 22 Oct 2026 15:18:16 +0000
Message-ID: <577424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577424
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On builders that mount Nix store paths read-only inside the build sandbox, 49 doctests in `sage-tests` fail with `OSError: [Errno 30] Read-only file system`. They're in `src/sage/repl/rich_output/{backend_doctest,output_graphics3d,output_video}.py`.

`OutputBuffer.from_file()` calls `_chmod_readonly()` on the bundled rich-output example files (`example.mp4`, `example.canvas3d`, …).
- Upstream skips files under `SAGE_SRC`. In nixpkgs these files are reached through the Python environment, so the skip doesn't apply.
- It then calls `os.chmod` and ignores only `PermissionError`.
- Store files are owned by root, so on a typical builder the chmod fails with `EPERM` and is ignored. That's why Hydra passes.
- When the store path is bind-mounted read-only, the kernel returns `EROFS` first. That isn't a `PermissionError`, so the doctests fail.

I checked the difference with a derivation that chmods a file in an input path: it gets `EROFS` on one builder and `EPERM` on another, both running Nix 2.36pre.

The patch returns early when the file already has no write bits, which is always true in the store, so it doesn't call `chmod` at all. Otherwise it catches `OSError`. Upstream `develop` still catches only `PermissionError`. https://github.com/sagemath/sage/issues/33256 is where that `except` came from. I've submitted the same fix upstream, with doctests: https://github.com/sagemath/sage/pull/43035.

## Things done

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
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Built `sage` (including `sage-tests`) on x86_64-linux at https://github.com/ConnorBaker/nixpkgs/commit/024986cb59f83e28ff5f1230a499d0e5fa7765eb (before only a comment changed), on a builder that mounts the store read-only: "All tests passed!" (553.9 s).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/577424
base-commit: 78c766b3ba11d557bd2748b41bae0a8c9fafff0f
