From: "Airzh1124" <Airzh1124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] asusctl: add driver runpath to rog-control-center
Date: Wed, 11 Nov 2026 15:47:36 +0000
Message-ID: <586781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586781
X-GitHub-Login: Airzh1124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NVIDIA's kernel modules register no hwmon device (unlike nouveau), so `rog-control-center` reads the dGPU temperature and usage through NVML. It loads `libnvidia-ml.so.1` with `dlopen()` (via the `nvml-wrapper` crate), but the binary has no runpath to the driver library directory, so the load fails. The error is swallowed upstream (`Nvml::init().ok()?`), so nothing is logged and the UI just shows `N/A` for both values.

This adds `/run/opengl-driver/lib` to the runpath of `rog-control-center` with `addDriverRunpath`. Only that binary is touched; it is the only one of the five that references `libnvidia-ml.so.1`.

### Testing

Tested on a ROG Strix G16 G615LR (NixOS unstable, NVIDIA 615.78.08, dGPU active, no hwmon node for the dGPU).

- Before: `LD_DEBUG=libs` shows `libnvidia-ml.so.1` being searched only in the binary's own runpath and glibc, failing on every poll. The UI shows `N/A` for dGPU temperature and usage.
- After: the library is loaded once from `/run/opengl-driver/lib/libnvidia-ml.so.1`, and the UI shows both values.

Ran `rog-control-center` (the binary this PR changes) and `asusctl` (`--help`, `info`). `asusd`, `asusd-user` and `asus-shutdown` are daemons and were not exercised separately; their runpaths are unchanged by this PR.

I have been working around this locally by wrapping the binary with `LD_LIBRARY_PATH`; I went with `addDriverRunpath` here because it does not leak the path into child processes and avoids a wrapper. Happy to switch if maintainers prefer the wrapper approach.

### AI disclosure

This change was developed with the help of Claude Code (Claude Fable 5, Claude Opus 5.5): it helped locate the cause, write the patch and draft this description. I reproduced the bug and verified the fix on my own hardware, and I have reviewed and understand the change.

## Things done


- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586781
base-commit: 41c95431a297a2b00bd3be2d3248bc7477abdeb9
