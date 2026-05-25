From: "llafon-analytics" <llafon-analytics@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia-x11: patched Discord Canary NVENC screenshare regresses after NVIDIA kernel-modules refactor
Date: Mon, 25 May 2026 10:59:08 +0000
Message-ID: <523958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523958
X-GitHub-Login: llafon-analytics
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Hardware-accelerated screensharing in Discord Canary currently breaks for me when using the NVIDIA driver package from `nixpkgs-unstable`, but works when building the same or newer upstream NVIDIA driver versions with the older stable nixpkgs NVIDIA packaging recipe.

This is **not** Discord's native Linux encoder path. Discord Canary is patched locally using the same general approach as:

https://github.com/relativemodder/discord-linux-vulkan-video-patcher

The patch enables Discord's Linux Vulkan/NVENC-related experiments in `discord_voice/index.js`.

I understand that this is not an officially supported Discord feature. However, the same patched Discord Canary package and the same upstream NVIDIA driver version behave differently depending only on the nixpkgs NVIDIA packaging recipe used to build the driver. That makes this look like a possible nixpkgs-side regression in the NVIDIA packaging refactor.

## System

- NixOS
- Wayland / Hyprland
- `hardware.nvidia.open = true`
- Kernel from `nixpkgs-unstable`: `linuxPackages_latest`
- Current kernel tested: `7.0.9`
- Discord Canary from `pkgs-unstable.discord-canary`
- Discord Canary patched declaratively in the NixOS configuration
- Vencord enabled through the nixpkgs Discord Canary override

## Tested combinations

| Driver | nixpkgs NVIDIA recipe | Result |
|---|---|---|
| `580.142` | stable NVIDIA recipe | works |
| `580.142` / `legacy_580` | unstable NVIDIA recipe | broken |
| `595.71.05` / `production` | unstable NVIDIA recipe | broken |
| `595.71.05` via stable `nvidiaPackages.mkDriver` | stable NVIDIA recipe | works |

The important data point is `580.142`: it uses the same upstream NVIDIA driver version and hashes in both stable and unstable, but only the unstable recipe breaks screensharing.

This suggests that the upstream NVIDIA driver version alone does not explain the regression.

## Discord Canary patching

Discord Canary is patched declaratively during the Nix build instead of mutating an installed Discord directory manually.

The package is based on `pkgs-unstable.discord-canary` with Vencord enabled:
```nix
discordCanaryBase = pkgs-unstable.discord-canary.override {
  withVencord = true;
};
```
Then `discord_voice/index.js` is modified during `postInstall`:
```nix
discord-canary = discordCanaryBase.overrideAttrs (oldAttrs: {
  nativeBuildInputs = (oldAttrs.nativeBuildInputs or [ ]) ++ [ pkgs.python3 ];

  postInstall = (oldAttrs.postInstall or "") + ''
    index_js="$out/opt/DiscordCanary/resources/discord_voice/index.js"

    python3 - "$index_js" <<'PY'
from pathlib import Path
import re
import sys

path = Path(sys.argv[1])
text = path.read_text()

text = re.sub(r'"vaapi"\s*,\s*', '', text)

if '"linux-nvenc"' not in text:
    text = text.replace(
        '"linux-v4l2",',
        '"linux-v4l2","linux-nvenc","useCaptureDeviceForEncode",',
        1,
    )

if '"linux-vulkan"' not in text:
    text = re.sub(
        r'("linux-v4l2"\s*,\s*"linux-nvenc"\s*,\s*"useCaptureDeviceForEncode"\s*,)',
        r'\1"linux-vulkan",',
        text,
        count=1,
    )

path.write_text(text)
PY
  '';
});
```
The wrapper also exposes the OpenGL driver libraries to Discord Canary:
```nix
wrapProgram "$out/opt/DiscordCanary/DiscordCanary" \
  --prefix LD_LIBRARY_PATH : /run/opengl-driver/lib
```
The same patched Discord Canary package was used across the working and broken tests. The variable changed in the successful workaround was only the NVIDIA nixpkgs recipe used to build the driver.

## Runtime symptoms

With the working NVIDIA driver recipe, Discord Canary logs show the stream using the NVIDIA encoder successfully, for example:
```text
codec: H265 (nvidia: cuda)
```
The stream starts normally, with a valid resolution and frame rate.

With the broken unstable NVIDIA recipe, Discord still appears to detect the encoder path, but the stream never starts producing frames. The logs show symptoms like:
```text
codec: H265 ()
input frame rate: 0
frames encoded: 0
resolution: 0 x 0
SignalEncoderTimedOut
Encoder timed out
```
This does not look like a simple “NVENC unavailable” failure. It looks more like the encoder/capture/import path is detected, but the actual frame pipeline breaks at runtime.

## Local workaround

This works for me:
```nix
hardware.nvidia.package =
  (pkgs.linuxPackagesFor config.boot.kernelPackages.kernel).nvidiaPackages.mkDriver {
    version = "595.71.05";
    sha256_64bit = "sha256-NiA7iWC35JyKQva6H1hjzeNKBek9KyS3mK8G3YRva4I=";
    sha256_aarch64 = "sha256-XzKloS00dFKTd4ATWkTIhm9eG/OzR/Sim6MboNZWPu8=";
    openSha256 = "sha256-Lfz71QWKM6x/jD2B22SWpUi7/og30HRlXg1kL3EWzEw=";
    settingsSha256 = "sha256-mXnf3jyvznfB3OfKd657rxv0rYHQb/dX/Riw/+N9EKU=";
    persistencedSha256 = "sha256-Z/6IvEEa/XfZ5F5qoSIPvXJLGtscYVqjFxHZaN/M2Ts=";
  };
```
This keeps the unstable kernel, but builds NVIDIA `595.71.05` using the older stable nixpkgs NVIDIA recipe.

## Suspected regression area

The upstream NVIDIA driver version alone does not seem to explain the issue.

The suspicious difference is the NVIDIA packaging refactor currently present in unstable:

- the stable recipe uses the older `generic.nix` / `open.nix` layout;
- unstable split kernel module handling into `kernel-modules.nix`;
- unstable has separate `modsrc`, `mod`, and `open` passthru outputs;
- with `hardware.nvidia.open = true`, NixOS uses `package.open`, so this path is directly relevant.

Given that the same upstream `580.142` driver works with the stable recipe and breaks with the unstable recipe, this looks like a possible regression introduced by the unstable NVIDIA packaging refactor, rather than a regression in Discord Canary or in the upstream NVIDIA `580.142` driver itself.

## Expected behavior

When using the same upstream NVIDIA driver version and the same patched Discord Canary package, the Vulkan/NVENC screenshare path should behave consistently across the stable and unstable nixpkgs NVIDIA recipes.

## Actual behavior

With the unstable NVIDIA recipe, Discord Canary appears to detect the encoder path, but the stream never produces frames and eventually times out.

## Notes

I realize this relies on an unofficial Discord Canary patch and may not be considered a supported use case by nixpkgs. Still, the comparison seems useful because the behavior changes when only the nixpkgs NVIDIA packaging recipe changes.

If there is a better component, label, or maintainer area for this report, please let me know.

## Disclosure

This issue was written with assistance from an LLM-based tool after manual testing and review. I am responsible for the report, the test matrix, and the observations described above.

### Steps to reproduce

1. Use NixOS on Wayland with Hyprland and NVIDIA open kernel modules enabled:
```nix
hardware.nvidia.open = true;
```
2. Use a kernel from `nixpkgs-unstable`, for example `linuxPackages_latest`.

3. Install Discord Canary from `pkgs-unstable.discord-canary` with Vencord enabled:
```nix
discordCanaryBase = pkgs-unstable.discord-canary.override {
  withVencord = true;
};
```
4. Patch Discord Canary's `discord_voice/index.js` during the Nix build to enable the Linux Vulkan/NVENC-related experiments, using the approach described in the issue body.

5. Wrap Discord Canary so that it can access the OpenGL driver libraries:
```nix
wrapProgram "$out/opt/DiscordCanary/DiscordCanary" \
  --prefix LD_LIBRARY_PATH : /run/opengl-driver/lib
```
6. Test Discord Canary screensharing with the unstable NVIDIA package, for example:
```nix
hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.production;
```
or with the unstable `legacy_580` package.

7. Start a Discord Canary screenshare and observe that the stream does not produce frames. The logs show symptoms such as:
```text
codec: H265 ()
input frame rate: 0
frames encoded: 0
resolution: 0 x 0
SignalEncoderTimedOut
Encoder timed out
```
8. Rebuild the same upstream NVIDIA driver version using the older stable nixpkgs NVIDIA recipe, for example with `nvidiaPackages.mkDriver`.

9. Start the same Discord Canary screenshare again.

10. Observe that the stream works and Discord logs show the NVIDIA encoder being used successfully, for example:
```text
codec: H265 (nvidia: cuda)
```
The same patched Discord Canary package is used in both cases. The relevant variable is the nixpkgs NVIDIA packaging recipe used to build the driver.

### Expected behaviour

When using the same upstream NVIDIA driver version and the same patched Discord Canary package, hardware-accelerated screensharing should behave consistently regardless of whether the NVIDIA driver is built with the stable or unstable nixpkgs packaging recipe.

In the working case, Discord Canary should start the stream normally, produce frames, report a valid resolution and frame rate, and use the NVIDIA encoder successfully, for example:

`codec: H265 (nvidia: cuda)`

The stream should not time out or remain stuck at `0 x 0` resolution with `0` encoded frames.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

This issue relies on an unofficial Discord Canary patch, so I understand that this may not be considered a fully supported nixpkgs use case.

However, the comparison still seems useful because the same patched Discord Canary package and the same upstream NVIDIA driver version behave differently depending only on the nixpkgs NVIDIA packaging recipe used to build the driver.

The most suspicious data point is `580.142`: the same upstream NVIDIA driver version works when built with the older stable nixpkgs recipe, but breaks when built with the unstable recipe.

The suspected regression area is the NVIDIA packaging refactor currently present in unstable:

- the stable recipe uses the older `generic.nix` / `open.nix` layout;
- unstable split kernel module handling into `kernel-modules.nix`;
- unstable has separate `modsrc`, `mod`, and `open` passthru outputs;
- with `hardware.nvidia.open = true`, NixOS uses `package.open`, so this path is directly relevant.

Local workaround:

Using the unstable kernel while building NVIDIA `595.71.05` with the older stable `nvidiaPackages.mkDriver` recipe makes the patched Discord Canary screenshare work again.

If this issue should be moved to another component, label, or maintainer area, please let me know.

## Disclosure

This issue was written with assistance from an LLM-based tool after manual testing and review. I am responsible for the report, the test matrix, and the observations described above.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.9, NixOS, 25.11 (Xantusia), 25.11.20260518.687f05a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - nixpkgs: `/nix/store/0mrdxm84242xz3anvbrvdllp3p24b1jy-source`

### Notify maintainers

@Kiskae @edwtjo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/523958
