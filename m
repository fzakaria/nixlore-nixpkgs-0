From: "keygenesis" <keygenesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] daggerfall-unity: fix build
Date: Thu, 26 Feb 2026 16:46:16 +0000
Message-ID: <494426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494426
X-GitHub-Login: keygenesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libMonoPosixHelper.so` requires `libz.so.1` at runtime, but `zlib` was missing from `buildInputs`, causing `autoPatchelfHook` to fail during the build. This adds `zlib` to fix it.

Build failure
<pre>
error: auto-patchelf could not satisfy dependency libz.so.1 wanted by
.../DaggerfallUnity_Data/MonoBleedingEdge/x86_64/libMonoPosixHelper.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use --ignore-missing="foo.so.1 bar.so etc.so".
</pre>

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/494426
base-commit: efc7b1153d9653c3fc6a71d51ff9998dc2c36e86
