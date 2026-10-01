From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] claude-code: use DT_RPATH for alsa-lib instead of LD_LIBRARY_PATH
Date: Thu, 01 Oct 2026 17:27:43 +0000
Message-ID: <569098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569098
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The claude-code wrapper prefixes `LD_LIBRARY_PATH` with alsa-lib (added in dbacac5678f3 for voice mode). Every child process inherits it, e.g. commands run by the Bash tool. If claude-code comes from a newer nixpkgs than the rest of the system, system binaries that load libasound **fail**:

```
ffmpeg: /nix/store/…-glibc-2.42-84/lib/libm.so.6: version `GLIBC_2.43' not found (required by /nix/store/…-alsa-lib-1.2.16.1/lib/libasound.so.2)
```

This PR drops the `LD_LIBRARY_PATH` prefix and lets autoPatchelf add `alsa-lib` to the binary's `DT_RPATH` (`runtimeDependencies` with `patchelfFlags = [ "--force-rpath" ]`).

Adding the rpath relocates `.gnu.version_d`, but patchelf does not update `DT_VERDEF` (NixOS/patchelf#664). `ld.so` then walks the clobbered old copy and segfaults in `_dl_check_map_versions` on aarch64-linux; x86_64-linux has the same stale pointer and only works because the old bytes happen to survive. The package therefore puts patchelf with the unmerged fix (NixOS/patchelf#665), backported to 0.15.2, into `nativeBuildInputs`, where autoPatchelf picks it up; the override can go once nixpkgs' patchelf includes it. 

The install check asserts `DT_RPATH`: a `DT_RUNPATH` would not reach the dlopen'd module and break voice mode silently.

The fix stays local rather than going into `patchelf` (stdenv mass rebuild) or `patchelfUnstable` (its other users would change behaviour without a review of their own). As claude-code is unfree, Hydra does not build the patched patchelf; it is built locally, which is cheap.


Voice mode (hold-to-talk) tested on my machine with this build: recording worked.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

This PR (investigation, change and description) was prepared with Claude Code and reviewed by me.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569098
base-commit: 6b60f9a36961645ff43059bcd8ab220153ef5e6f
