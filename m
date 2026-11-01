From: "font44" <font44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] ersatztv-next: init at 0.2.4; ersatztv: 26.11.3 -> 26.11.6, fix default Next engine
Date: Sun, 01 Nov 2026 02:03:48 +0000
Message-ID: <581614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581614
X-GitHub-Login: font44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages [ErsatzTV Next](https://github.com/ErsatzTV/next), the Rust streaming engine of ErsatzTV, and wires it into `ersatztv`.

Since 26.11.0, ErsatzTV [migrates all channels to the Next streaming engine and uses it for new channels](https://github.com/ErsatzTV/legacy/blob/v26.11.6/CHANGELOG.md). It looks for `ersatztv-channel` in `ETV_NEXT_FOLDER`, falling back to the directory of its own executable. Upstream's Docker image and release archives ship the two together, but in nixpkgs that directory is ErsatzTV's own store path, which doesn't contain `ersatztv-channel`. So with the `ersatztv` package as it is today, channels on the default engine can't stream, and the UI reports the Next version as `n/a`. Upstream also plans to remove the legacy engine in 26.12.

- `ersatztv-next: init at 0.2.4`. Rust workspace; installs `ersatztv`, `ersatztv-channel` and `ersatztv-playout-generator`, matching upstream releases. The hardware-acceleration probes `dlopen` libva, libvpl, OpenCL and Vulkan, so those (`passthru.runtimeLibs`) are added to the RPATH along with the driver runpath. Uses ffmpeg from nixpkgs; upstream recommends its own patched ffmpeg build, which `channel.json` can still point to.
- `ersatztv: 26.11.3 -> 26.11.6` ([release](https://github.com/ErsatzTV/legacy/releases/tag/v26.11.6)). **Breaking:** all requests under `/api` now need an `X-Etv-Api-Key` header, with the key generated on first start into `api-secrets.json` in the config folder. The NixOS test reads it from there.
- `ersatztv: fix streaming with the default Next engine`. The wrapper sets `ETV_NEXT_FOLDER` to `ersatztv-next` with `--set-default`, so it still works outside the NixOS module and can be overridden through `services.ersatztv.environment`. The NixOS test now checks that ErsatzTV finds the engine and that `ersatztv-next` serves an HLS channel.
- `ersatztv: add bash to wrapper PATH for MPEG-TS scripts`. ErsatzTV runs the MPEG-TS script behind `/iptv/channel/{number}.ts` with `bash` ([source](https://github.com/ErsatzTV/legacy/blob/v26.11.6/ErsatzTV.Infrastructure/FFmpeg/MpegTsScriptService.cs#L124)), which wasn't on the service PATH, so that endpoint failed. This isn't specific to the Next engine; 26.11.3 on master is affected too.
- `ersatztv{,-next}: add passthru.tests`, pointing both at `nixosTests.ersatztv`.
- Adds me (font44) as co-maintainer of `ersatztv`, `ersatztv-next`, the module and the test. I run ErsatzTV on NixOS and plan to keep both engines working.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Testing details:
- Standalone `ersatztv-next` on x86_64-linux, following the upstream quick start: `add-lineup`, `ersatztv-playout-generator`, then the server on loopback. `channels.m3u`, `xmltv.xml` and the HLS playlists are served, and segments probe as h264/aac.
- `nixosTests.ersatztv` passes. I ran it with `nixos-test-driver` on a machine without KVM, so a run on a KVM machine is still welcome.
- `nixpkgs-review rev` on the PR head (`b7ead8f5f1a5`), merged into master at `8111b98d4be5`: `ersatztv` and `ersatztv-next` build on x86_64-linux. The only other changed attributes, `nixos-install-tools` and `tests.nixos-functions.nixos-test` (from the module's maintainer list), are skipped by nixpkgs-review by default.

  nixpkgs-review result
Command: `nixpkgs-review rev b7ead8f5f1a5 --systems x86_64-linux`

  ### `x86_64-linux`

  ✅ 2 packages built:
  - ersatztv
  - ersatztv-next

  ⏩ 2 packages skipped by default:
  - nixos-install-tools
  - tests.nixos-functions.nixos-test

**AI disclosure:** this PR (code, commit messages and this description) was prepared with Claude Code (Claude Opus 5.5). Each commit has an `Assisted-by:` trailer; the bash fix was also assisted by pi 1.4.0 (deepseek/deepseek-flash-latest).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/581614
base-commit: 89cdf63ce9147c6da4b6cebedf0f9a9bd3ce7a09
