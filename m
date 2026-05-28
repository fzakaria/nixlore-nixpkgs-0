From: "Soupstraw" <Soupstraw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia-x11: missing egl_external_platform.d JSON files
Date: Thu, 28 May 2026 09:53:09 +0000
Message-ID: <525152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525152
X-GitHub-Login: Soupstraw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- 25.11

### Describe the bug

I recently did an update to my NixOS and after that all XWayland programs showed low FPS and tearing. It seems that this regression was introduced by 6.12.91, I did not have any problems with 6.12.90.

I tested with the open NVIDIA drivers, versions 595.71.05 and 580.142 and the version of the NVIDIA driver did not seem to have any effect. The issue also seemed to persist after switching to the closed drivers. I'm using RTX 4090 as my dGPU.

Here are the results of all my tests:
```
kernel   | nvidia     | works?
6.18.33  | 595.71.05  | NO: tearing/stuttering
6.12.90  | 580.142    | YES (nixpkgs rev d233902339c02a9c334e7e593de68855ad26c4cb)
6.18.33  | 580.142    | NO: tearing/stuttering
6.12.91  | 595.71.05  | NO: tearing/stuttering
6.12.91  | 580.142    | NO: tearing/stuttering
```

I ran `vkcube` via XWayland to test for issues with `env -u WAYLAND_DISPLAY vkcube`. For all the versions that didn’t work, I saw horizontal tears and the framerate did not go above 29, while with the good version I got no tearing and 60 FPS. I did not notice any issues when running `vkcube` on Wayland natively.

After some digging around, I found out that `nvidia-x11-595.71.05` no longer installs the necessary EGL json files in `/run/opengl-driver/share/egl/egl_external_platform.d/`, which causes XWayland programs to pick my iGPU as the rendering device instead of the dGPU. I had to copy these JSON files from an older nvidia derivation over to a new directory and then point the `__EGL_EXTERNAL_PLATFORM_CONFIG_DIRS` environment variable to that directory before launching Sway. With that workaround I managed to get XWayland programs running with normal performance and no tearing.

I assume these JSON files should be installed automatically, but currently they are not being installed.

### Steps to reproduce

On `64c08a7ca051951c8eae34e3e3cb1e202fe36786`, install kernel version 6.18.33 and 595.71.05 (or any other combo from the table). Launch sway, then run `env -u WAYLAND_DISPLAY vkcube`. Observe that the program picks the iGPU as the rendering device.

### Expected behaviour

I would expect XWayland programs to use my dGPU, not the integrated GPU.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 25.11 (Xantusia), 25.11.20260522.b77b3de`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - nixpkgs: `/nix/store/whpmnfw6wj42iy2r38i53kfiqd84mfw7-source`

### Notify maintainers

@Kiskae 
@edwtjo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/525152
