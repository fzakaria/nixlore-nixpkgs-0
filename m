From: "VaultSoldier" <VaultSoldier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud-talk-desktop: fails to launch on wayland nvidia
Date: Fri, 28 Nov 2025 06:58:23 +0000
Message-ID: <465861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465861
X-GitHub-Login: VaultSoldier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Can't open nextcloud-talk-desktop on wayland with nvidia gpu.

It works through xwayland when launching  with --ozone-platform=x11 flag

### Steps to reproduce

Launch nextcloud-talk-desktop on wayland with nvidia

### Expected behaviour

nextcloud-talk-desktop opens

### Relevant log output

```console
nextcloud-talk-desktop

[185768:1128/114846.979790:ERROR:ui/gl/angle_platform_impl.cc:42] Display.cpp:1089 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1089 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[185768:1128/114846.979871:ERROR:ui/gl/egl_util.cc:92] EGL Driver message (Critical) eglInitialize: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[185768:1128/114846.979913:ERROR:ui/gl/gl_display.cc:640] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[185768:1128/114846.979985:ERROR:ui/gl/angle_platform_impl.cc:42] Display.cpp:1089 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1089 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[185768:1128/114846.980017:ERROR:ui/gl/egl_util.cc:92] EGL Driver message (Critical) eglInitialize: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[185768:1128/114846.980040:ERROR:ui/gl/gl_display.cc:640] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[185768:1128/114846.980062:ERROR:ui/gl/gl_display.cc:675] Initialization of all EGL display types failed.
[185768:1128/114846.980085:ERROR:ui/ozone/common/gl_ozone_egl.cc:26] GLDisplayEGL::Initialize failed.
[185768:1128/114846.984334:ERROR:ui/gl/angle_platform_impl.cc:42] Display.cpp:1089 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1089 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[185768:1128/114846.984370:ERROR:ui/gl/egl_util.cc:92] EGL Driver message (Critical) eglInitialize: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[185768:1128/114846.985048:ERROR:ui/gl/gl_display.cc:640] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[185768:1128/114846.985110:ERROR:ui/gl/angle_platform_impl.cc:42] Display.cpp:1089 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1089 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[185768:1128/114846.985143:ERROR:ui/gl/egl_util.cc:92] EGL Driver message (Critical) eglInitialize: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[185768:1128/114846.985168:ERROR:ui/gl/gl_display.cc:640] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[185768:1128/114846.985193:ERROR:ui/gl/gl_display.cc:675] Initialization of all EGL display types failed.
[185768:1128/114846.985219:ERROR:ui/ozone/common/gl_ozone_egl.cc:26] GLDisplayEGL::Initialize failed.
[185768:1128/114846.985825:ERROR:components/viz/service/main/viz_main_impl.cc:189] Exiting GPU process due to errors during initialization
Vue Devtools extension is installed
[185729:1128/114851.419996:ERROR:extensions/browser/service_worker/service_worker_task_queue.cc:426] DidStartWorkerFail kflpndhfbjcljhlnlhdnhgphpmjhaapa: 5
```

### Additional context

Fails  to create /home/vs/.config/Nextcloud Talk/extensions/

Creating directory manually resolves this issue

MY nvidia.nix:
```
{ config, lib, pkgs, ... }:

{
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = true;
    powerManagement.finegrained = false;
    open = true;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.beta;
  };

  nixpkgs.config.cudaSupport = true;
  hardware.nvidia-container-toolkit.enable = true;
  environment.systemPackages = with pkgs; [ btop ];
  nixpkgs.overlays =
    [ (self: super: { btop = super.btop.override { cudaSupport = true; }; }) ];
}
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 25.11 (Xantusia), 25.11.20251124.5ae3b07`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.05, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/g02rq8ap30x3fp8zrz07ip5v1s0pzidn-source`

### Notify maintainers

@kashw2 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/465861
