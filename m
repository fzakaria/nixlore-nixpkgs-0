From: "olafkfreund" <olafkfreund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sunshine: NVENC is compiled out by default, and the resulting failure looks like a capture bug
Date: Wed, 02 Sep 2026 13:18:19 +0000
Message-ID: <559144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559144
X-GitHub-Login: olafkfreund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`pkgs.sunshine` is built without CUDA unless the user opts in, so on NVIDIA hardware it silently falls back to `libx264` — and the error it emits points at the capture path rather than at the missing CUDA support, which makes it very hard to diagnose.

`pkgs/by-name/su/sunshine/package.nix` (master):
```nix
cudaSupport ? config.cudaSupport,
...
++ lib.optionals (!cudaSupport) [
  (lib.cmakeBool "SUNSHINE_ENABLE_CUDA" false)
]
```
That undefines `SUNSHINE_BUILD_CUDA`, and **every** CUDA encode path in Sunshine sits behind that `#ifdef`. The one that matters on Wayland is in `src/platform/linux/wlgrab.cpp`:
```cpp
std::unique_ptr<platf::avcodec_encode_device_t> make_avcodec_encode_device(platf::pix_fmt_e pix_fmt) override {
#ifdef SUNSHINE_BUILD_VAAPI
      if (mem_type == platf::mem_type_e::vaapi) { ... }
#endif
#ifdef SUNSHINE_BUILD_CUDA
      if (mem_type == platf::mem_type_e::cuda) {
        return cuda::make_avcodec_encode_device(width, height, false);
      }
#endif
      return std::make_unique<platf::avcodec_encode_device_t>();
}
```
With the block compiled out the function falls through and returns a plain `avcodec_encode_device_t` — the **software** converter. ffmpeg still advertises `h264_nvenc`, Sunshine still creates it, and then the software `sws_scale` in front of it fails on the dmabuf frame (`src/video.cpp:142`):
```text
Info:  Trying encoder [nvenc]
Info:  Screencasting with Wayland's protocol
Info:  Creating encoder [h264_nvenc]
Error: Couldn't scale frame: Invalid argument
Info:  Encoder [nvenc] failed
Info:  Found H.264 encoder: libx264 [software]
```
Nothing in that names CUDA. `Couldn't scale frame: Invalid argument` reads as a capture/format problem, and the KMS-capture path emits the same class of failure, so the obvious next move is to go fiddling with `capSysAdmin` and capture backends — none of which can possibly help, because the code simply is not in the binary.

On the KMS path the diagnostic is better (`Attempting to use NVENC without CUDA support. Reverting back to GPU -> RAM -> GPU`, from the matching `#ifndef` in `kmsgrab.cpp`), but that branch is unreachable on the NVIDIA proprietary driver, where kmsgrab enumerates no scanout plane with a framebuffer.

### Steps To Reproduce

On an NVIDIA host running a wlroots-based compositor, with the stock package:

1. `services.sunshine.enable = true;`
2. `journalctl --user-unit sunshine | grep "Found H.264"` → `libx264 [software]`
3. `nm -C $(readlink -f $(which sunshine)) | grep -ic cuda` → `0`

Then `services.sunshine.package = pkgs.sunshine.override { cudaSupport = true; };`:
```text
Info: Found H.264 encoder: h264_nvenc [nvenc]
Info: Found HEVC encoder: hevc_nvenc [nvenc]
```
Symbol count goes 0 → 3989.

Verified on `2026.516.143833` (the version currently on master), nixpkgs `34ab99075ac4f7e40cf037eef32cb1c360bb85e9`, RTX 3070 Ti, driver 595.99.02, Hyprland, capture via `zwlr_screencopy_manager_v1`.

### Expected behavior

At minimum, a user who enables `services.sunshine` on an NVIDIA machine should not silently get software encoding with no message naming the cause.

Some options, roughly in increasing order of cost:

1. **Warn.** Have the NixOS module emit a `warning` when the package lacks CUDA and `services.xserver.videoDrivers` contains `nvidia`. Cheapest, and it turns a multi-hour diagnosis into a one-line hint.
2. **Document.** A note in the module option description that hardware encoding on NVIDIA requires `cudaSupport`. Cheap, easily missed.
3. **Default it from the host's drivers**, e.g. the module selecting a `cudaSupport = true` package when the NVIDIA driver is in use. Correct-by-default, but it puts a CUDA toolkit build in the path of anyone enabling the service, and it is not cached.

I do not have a strong opinion on which; (1) alone would have saved the entire investigation. Happy to open a PR for the warning if maintainers think it is the right shape.

### Secondary note: `capSysAdmin` and `cudaSupport` interact badly

`nixos/modules/services/networking/sunshine.nix`:
```nix
security.wrappers.sunshine = mkIf cfg.capSysAdmin {
  ...
  source = getExe cfg.package;
};
```
With `cudaSupport = true`, `postFixup` replaces `$out/bin/sunshine` with a `wrapProgram` shell script, so `getExe` returns a script and the capability wrapper's source is a `#!` script rather than an ELF. I have not chased what that ends up granting in practice and am not claiming a vulnerability — but a capability wrapper whose target silently becomes a bash script when an unrelated build flag is flipped seems worth a look, and at the least the two options are not composable as written.

(For what it's worth, on the proprietary NVIDIA driver `capSysAdmin` appears to buy nothing anyway: with `CAP_SYS_ADMIN` confirmed present in the permitted set, `kms_display_names` returns an empty list and Sunshine exits with `Unable to initialize capture method`.)

### Related

- #272221 — same symptom (`Cannot load libcuda.so.1` / software encoding), closed as a duplicate of #305891. That thread contains the `Attempting to use NVENC without CUDA support` line, i.e. this same root cause, but the discussion stayed on the loader error.
- #305891 — `cudaSupport = true` failing to work on many revisions. That is fixed; it builds and works on the current version. This issue is about the **default**, not about the override being broken.

### Notify maintainers

@devusb @anish

### Metadata
```
nixpkgs: 34ab99075ac4f7e40cf037eef32cb1c360bb85e9
sunshine: 2026.516.143833
system: x86_64-linux
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/559144
