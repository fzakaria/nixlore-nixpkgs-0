From: "VladyslavZavadskyi" <VladyslavZavadskyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia-container-toolkit: CDI spec omits libglvnd EGL vendor JSON and Vulkan ICD JSON, breaking graphics in GPU containers
Date: Tue, 09 Jun 2026 10:53:26 +0000
Message-ID: <529876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529876
X-GitHub-Login: VladyslavZavadskyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

This issue concerns mostly running GUI applications inside of containers, but probably isn't exclusive to this use-case.

`hardware.nvidia-container-toolkit.enable = true` generates a CDI spec (`/var/run/cdi/nvidia-container-toolkit.json`) that bind-mounts the NVIDIA driver libraries (`libEGL_nvidia`, `libGLX_nvidia`, `libnvidia-eglcore`, etc.) into containers and registers their directory with the `update-ldcache` hook, but **omits the libglvnd EGL vendor JSON (`egl_vendor.d/10_nvidia.json`) and the Vulkan ICD JSON (`vulkan/icd.d/nvidia_icd.json`)**.

These JSONs are what libglvnd and the Vulkan loader use to discover that an NVIDIA driver is available. Without them the libraries are mounted but never dispatched to.

**LLM-use disclosure:** this issue was found with an assistance of a LLM and the proposed workaround is proposed by it. I myself lack expertise in package-management to know if this is the proper fix. I did my best to understand the issue at hand and to spare maintainers from overabundant LLM output.

### Steps to reproduce

```nix
{
  hardware.nvidia.open = true; 
  hardware.nvidia-container-toolkit.enable = true;
  virtualisation.podman.enable = true;
}
```
 
Then, on the example of colmap gui:
 
```console
$ podman run --rm --device nvidia.com/gpu=all -it docker.io/colmap/colmap:latest bash
# in container:
$ ls /usr/share/glvnd/egl_vendor.d/
50_mesa.json
$ ls /usr/share/vulkan/icd.d/ | grep -i nvidia
(nothing)
$ colmap gui
qt.qpa.wayland: EGL not available
QOpenGLWidget is not supported on this platform.
QRhiGles2: Failed to create temporary context
[...]
```


### Expected behaviour

The generated CDI spec should include mounts for:
 
- `/usr/share/glvnd/egl_vendor.d/10_nvidia.json` - libglvnd EGL vendor
- `/usr/share/vulkan/icd.d/nvidia_icd.json` - Vulkan ICD
with content that uses bare sonames so the in-container `ldconfig`
(populated by the existing `update-ldcache` hook) resolves them.


### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

### Workaround

Synthesize the JSONs in nixpkgs and inject them via the existing
`hardware.nvidia-container-toolkit.mounts` option:
 
```nix
{ config, pkgs, ... }:
let
  nvidiaEglVendor = pkgs.writeText "10_nvidia.json" ''
    {
      "file_format_version": "1.0.0",
      "ICD": { "library_path": "libEGL_nvidia.so.0" }
    }
  '';
  nvidiaVulkanIcd = pkgs.writeText "nvidia_icd.json" ''
    {
      "file_format_version": "1.0.1",
      "ICD": {
        "library_path": "libGLX_nvidia.so.0",
        "api_version": "1.4.329"
      }
    }
  '';
in {
  hardware.nvidia-container-toolkit.mounts = [
    { hostPath      = "${nvidiaEglVendor}";
      containerPath = "/usr/share/glvnd/egl_vendor.d/10_nvidia.json"; }
    { hostPath      = "${nvidiaVulkanIcd}";
      containerPath = "/usr/share/vulkan/icd.d/nvidia_icd.json"; }
  ];
}
```
 
After rebuild + `systemctl restart nvidia-container-toolkit-cdi-generator`,
`colmap gui` runs with hardware EGL and Vulkan apps see the NVIDIA device.


### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.11, NixOS, 26.05 (Yarara), 26.05.20260608.bd0ff2d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-25.11, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/vlq3lnsh2xij0d9blab16pq0sr09z4nl-source`
```

### Notify maintainers


@cpcloud @christoph-heiss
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
GitHub: https://github.com/NixOS/nixpkgs/issues/529876
