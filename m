From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa: 26.2.0 can hard-hang Intel iGPUs (i915) with certain apps (e.g. firefox, WezTerm)
Date: Sun, 16 Aug 2026 11:03:27 +0000
Message-ID: <553285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553285
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The `mesa` 26.2.0 contains an upstream **Intel (NIR/BRW) driver regression** that can cause a hard iGPU hang / whole-system freeze when an application runs fragment shaders using dual-source blending. Known affected apps: **Firefox** (this report), **WezTerm** (upstream report).

Upstream: https://gitlab.freedesktop.org/mesa/mesa/-/work_items/16066 — already **fixed** but not release yet, so nixpkgs does not contain the fix.

### Steps to reproduce

1. `x86_64-linux` NixOS with `mesa` 26.2.0 on an Intel iGPU as render/display path
2. Start Firefox (or run WezTerm), use the APP for a while.
3. Whole machine freezes; `i915 GPU HANG: ecode 12:1:85dfXXXX` in dmesg; Firefox logs 3x `WR_POST_UPDATE in Parent process` then crashes (DeviceReset)
4. A/B: same system against Mesa 26.1.4's EGL/Vulkan files does not hang


### Expected behaviour

App works fine, do not hang or crash.

### Screenshots

_No response_

### Relevant log output

```console
# kernel-side hang evidence
❄ ➜ : sudo journalctl -b -k | rg 'i915.*(HANG|ecode|reset)'
8月 16 16:41:57 ai kernel: i915 0000:00:02.0: vgaarb: VGA decodes changed: olddecodes=io+mem,decodes=none:owns=mem
8月 16 16:42:49 ai kernel: i915 0000:00:02.0: [drm] GPU HANG: ecode 12:1:85dffffb, in Renderer [3925]
8月 16 16:42:49 ai kernel: i915 0000:00:02.0: [drm] Renderer[3925] context reset due to GPU hang
8月 16 16:49:17 ai kernel: i915 0000:00:02.0: [drm] GPU HANG: ecode 12:1:84dfdffb, in Renderer [9116]
8月 16 16:49:17 ai kernel: i915 0000:00:02.0: [drm] Renderer[9116] context reset due to GPU hang
8月 16 16:51:21 ai kernel: i915 0000:00:02.0: [drm] GPU HANG: ecode 12:1:85dffffb, in Renderer [9116]
8月 16 16:51:21 ai kernel: i915 0000:00:02.0: [drm] Renderer[9116] context reset due to GPU hang
8月 16 16:51:30 ai kernel: i915 0000:00:02.0: [drm] GPU HANG: ecode 12:1:84dffffa, in Renderer [9116]
8月 16 16:51:30 ai kernel: i915 0000:00:02.0: [drm] Renderer[9116] context reset due to GPU hang

# firefox-side resets (stderr lands in the user session journal)
✦ ❄ ➜ : journalctl --user -b | rg 'WR_POST_UPDATE|DeviceReset'
8月 16 16:42:49 ai firefox[3036]: [GFX1-]: Detect DeviceReset DeviceResetReason::RESET DeviceResetDetectPlace::WR_POST_UPDATE in Parent process
```

  ### Temporary per-application workaround for testing

  This runs an affected application with the Intel EGL/Vulkan drivers from Mesa 26.1.x, without downgrading Mesa system-wide.

  Fully exit the affected application first. Single-instance applications may otherwise reuse an existing process and ignore these environment overrides.

  ```bash
  # Method 1: use a Mesa 26.1.x build already in the Nix store.
  MESA_OLD=$(
    find /nix/store -maxdepth 1 -type d -name '*-mesa-26.1.*' -print 2>/dev/null |
      while read -r path; do
        if [ -f "$path/share/glvnd/egl_vendor.d/50_mesa.json" ] &&
           [ -f "$path/share/vulkan/icd.d/intel_icd.x86_64.json" ]; then
          printf '%s\n' "$path"
          break
        fi
      done
  )

  # Method 2: fetch a known-good Mesa 26.1.4 build if none is available locally.
  if [ -z "${MESA_OLD:-}" ]; then
    MESA_OLD=$(
      nix build --no-link --print-out-paths \
        'github:NixOS/nixpkgs/d407951447dcd00442e97087bf374aad70c04cea#mesa' |
        tail -n1
    )
  fi

  if [ -z "${MESA_OLD:-}" ]; then
    echo "Could not find or build Mesa 26.1.x" >&2
    exit 1
  fi

  run-with-mesa-26-1() {
    __EGL_VENDOR_LIBRARY_FILENAMES="$MESA_OLD/share/glvnd/egl_vendor.d/50_mesa.json" \
    VK_ICD_FILENAMES="$MESA_OLD/share/vulkan/icd.d/intel_icd.x86_64.json" \
    "$@"
  }
  ```

  Then start the affected application, for example:

  ```bash
  run-with-mesa-26-1 firefox
  run-with-mesa-26-1 wezterm
  ```

  Mesa 26.1.4 and 26.1.6 are known to avoid the regression in the reported cases.

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.44, NixOS, 26.11 (Zokor), 26.11.20260811.8e2eeb9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/9h6jac2qzgapgwhn9pgdrgzni2zcg081-source`

### Notify maintainers

@K900 @vcunat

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
GitHub: https://github.com/NixOS/nixpkgs/issues/553285
