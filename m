From: "rawquartz" <rawquartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libvmaf: 3.0.0 -> 3.2.1
Date: Fri, 30 Oct 2026 15:38:01 +0000
Message-ID: <581021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581021
X-GitHub-Login: rawquartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #506105

Updates `libvmaf` from `3.0.0` to `3.2.1`:
- Release notes: [v3.1.0](https://github.com/Netflix/vmaf/releases/tag/v3.1.0), [v3.2.0](https://github.com/Netflix/vmaf/releases/tag/v3.2.0), [v3.2.1](https://github.com/Netflix/vmaf/releases/tag/v3.2.1) (`v3.2.1` also fixes using the new VMAF v1 models without `enable_float=true`, per Netflix/vmaf#1558).
- `xxd.nix`: accept `-i` alongside `--include`, as upstream switched its Meson `custom_target` invocation from `xxd --include` to `xxd -i`.
- `package.nix`: patch `meson.build` project version (`3.2.0` -> `3.2.1`), which upstream didn't bump when tagging `v3.2.1` (guarded by `finalAttrs.version == "3.2.1"`), fixing `passthru.tests.version` and `libvmaf.pc`. Also drop the obsolete FreeBSD `_XOPEN_SOURCE=600` substitution, which was also removed upstream.

cc @cfsmp3

*(On the AI policy: research, commit, and PR summary prepared with assistance from Antigravity / Gemini 4 Argon (high). Reviewed and build/tested on x86_64-linux including `vmaf_v0.6.1`, `vmaf_v1.0.16_3d0h`, `libaom`, and `ffmpeg`.)*

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/581021
base-commit: a997b4df98fe9af5d03ef9f06f3c9582aa2d67bb
