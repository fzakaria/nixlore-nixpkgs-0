From: "Pierre-Thibault" <Pierre-Thibault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discord: video background effects render a black camera frame (MediaPipe model opened O_RDWR against read-only Nix store)
Date: Mon, 20 Jul 2026 13:40:01 +0000
Message-ID: <543857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543857
X-GitHub-Login: Pierre-Thibault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Video background effects (the "Video Backgrounds" feature Discord shipped for the Linux client in March 2026) can be selected in Settings → Voice & Video, but the camera preview and outgoing video both go **completely black** as soon as an effect is applied. Plain video (no effect) works fine; only the segmentation-based effects are affected.

### Root cause

Discord's bundled `libmediapipe.so` (in the `discord_voice` module) opens its segmentation model file with **`O_RDWR`**, not read-only:

```
openat(AT_FDCWD, ".../modules/discord_voice/selfie_segmentation_landscape.tflite", O_RDWR) = -1 EACCES (Permission denied)
```
(confirmed with `strace -f -e trace=openat`)

nixpkgs' `discord-stage-modules` script (`pkgs/applications/networking/instant-messengers/discord/linux.nix:152-162`) stages every module — including `discord_voice`, which contains the two `.tflite` resource files — as a **symlink straight into the read-only Nix store**:

```sh
stageModules = writeShellScript "discord-stage-modules" ''
  store_modules="$1"
  modules_dir="${XDG_CONFIG_HOME:-$HOME/.config}/${lib.toLower binaryName}/${version}/modules"
  rm -rf "$modules_dir"
  mkdir -p "$modules_dir"
  for m in ${lib.concatStringsSep " " (lib.attrNames moduleSrcs)}; do
    ln -sn "$store_modules/$m" "$modules_dir/$m"
  done
  ...
'';
```

Because the store is read-only, the `O_RDWR` open fails with `EACCES`, MediaPipe's `ResourceProviderCalculator` reports `Failed to load resource: mediapipe/modules/selfie_segmentation/selfie_segmentation_landscape.tflite`, the calculator graph errors out on every frame, and the background-effect filter produces a black frame instead of falling back to the unmodified camera image.

Confirmed as the actual cause: replacing the `discord_voice` symlink with a real writable copy (`cp -rL` + `chmod -R u+w`) makes the feature work immediately, with no other change. This is not a viable permanent fix since `discord-stage-modules` re-runs `rm -rf`+`ln -sn` on every launch and would need to be blocked or patched to survive.

### Steps to reproduce

1. On NixOS, install `discord` from nixpkgs (tested at version 1.0.138).
2. Open Discord, join or preview a video call.
3. In the camera settings, select any video background effect.
4. Camera preview and outgoing video become solid black. `~/.config/discord/logs/discord-webrtc_0` shows repeated:
   ```
   Calculator::Open() for node "selfiesegmentationgpuxnnpack__selfiesegmentationmodelloader__ResourceProviderCalculator" failed: Failed to load resource: mediapipe/modules/selfie_segmentation/selfie_segmentation_landscape.tflite
   resource provider error
   [...] (media_pipe_filter_impl.cpp:267): Failed to submit frame: Graph has errors:
   ```

### Expected behavior

Selecting a video background effect should segment and composite the camera image, not produce a black frame.

### Suggested fix direction

`discord_voice` (or at least the MediaPipe resource files it ships) needs to live somewhere writable rather than being symlinked into the Nix store — e.g. staging that specific module as a copy instead of a symlink, similar to how other stateful Discord data already lives under `$HOME/.config`. I haven't checked whether other modules have the same requirement, only `discord_voice`.

### Additional context

- This appears to be an actual Discord/MediaPipe behavior (opening a model file `O_RDWR` when only read access should be needed), which non-Nix installs on other distros likely never hit because their install paths are writable by default. On NixOS it's exposed because the entire module tree is a read-only store symlink.
- `nix-info`:
  ```
  - system: "x86_64-linux"
  - host os: Linux 6.18.37, NixOS, 26.05 (Yarara), 26.05.20260704.a50de1b
  - multi-user?: yes
  - sandbox: yes
  - version: nix-env (Nix) 2.34.7
  - channels(root): "nixos-26.05, nixos-unstable"
  ```
- Discord version: 1.0.138 (stable branch)

---
Diagnosed with AI assistance (Claude / Claude Code) — log analysis and `strace` tracing to locate the failing syscall, and the workaround was tested live before writing this report. I've reviewed and confirm the above.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/543857
