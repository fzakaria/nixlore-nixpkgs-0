From: "ZZBaron" <ZZBaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Godot 4.7: Forward+ and Mobile Renderer not working with nvidia GPU
Date: Fri, 17 Jul 2026 03:10:52 +0000
Message-ID: <542797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542797
X-GitHub-Login: ZZBaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Godot 4.7 on nixpkgs cannot create new projects with Forward+ or Mobile renderer, with a newish nvidia card. Also crashes when trying to load projects that were saved with one of theses renderers.

### Steps to reproduce
```bash
nix-shell -p godot_4_7 # unstable branch

godot # cant create new project with Forward+ or Mobile renderer 
```
### Expected behaviour

Forward+ and Mobile renderer worked fine with my nvidia card in Godot 4.6

### Screenshots

https://github.com/user-attachments/assets/2ebab8a7-5195-446d-8787-590f3b16fef4
https://github.com/user-attachments/assets/79322e26-4b2f-4b50-8b09-f1738aa5af4a

### Relevant log output
```console
This is after trying to load a previous project that was saved with the Forward+ renderer:

ERROR: Couldn't create Vulkan device (VkResult error -3).                                                                                     godot_4_7
   at: _initialize_device (drivers/vulkan/rendering_device_driver_vulkan.cpp:1500)
ERROR: Couldn't initialize Vulkan device. This may be caused by an incompatible or outdated graphics driver.
   at: initialize (drivers/vulkan/rendering_device_driver_vulkan.cpp:1854)
ERROR: Failed to initialize driver for device.
   at: initialize (servers/rendering/rendering_device.cpp:8376)
WARNING: Display driver x11 failed, falling back to wayland.
     at: setup2 (main/main.cpp:3376)
ERROR: Couldn't create Vulkan device (VkResult error -3).
   at: _initialize_device (drivers/vulkan/rendering_device_driver_vulkan.cpp:1500)
ERROR: Couldn't initialize Vulkan device. This may be caused by an incompatible or outdated graphics driver.
   at: initialize (drivers/vulkan/rendering_device_driver_vulkan.cpp:1854)
ERROR: Failed to initialize driver for device.
   at: initialize (servers/rendering/rendering_device.cpp:8376)
ERROR: Can't create the Wayland display server.
   at: create_func (platform/linuxbsd/wayland/display_server_wayland.cpp:2269)
ERROR: Unable to create DisplayServer, all display drivers failed.
Use "--headless" command line argument to run the engine in headless mode if this is desired (e.g. for continuous integration).
   at: setup2 (main/main.cpp:3386)
```
### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.11 (Zokor), 26.11.20260705.d407951-patched`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/ifpab9hxqmk2biwy594da8ipxzsp3y4s-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/542797
