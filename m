From: "betmut" <betmut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa: No EGL / GL configurations available across GPU terminals (Kitty, Ghostty, Alacritty) on Intel Broadwell
Date: Sat, 29 Aug 2026 08:05:40 +0000
Message-ID: <557626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557626
X-GitHub-Login: betmut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Following a system upgrade from commit ffb3c9b (2026-08-19) to 9fbb54b (2026-08-26),  widely used GPU-accelerated terminals such as alacritty, ghostty, and kitty fail to start due to missing or invalid EGL / GL configurations.

This affects multiple distinct windowing and rendering stacks:

1. Kitty (GLFW / EGL): EGL: No EGLConfigs returned / Failed to find a suitable EGLConfig
2. Ghostty (GTK4 / libadwaita / EGL): warning(gtk_ghostty_surface): failed to make GL context current: No EGL configuration available
3. Alacritty (Winit / glutin / GL): Error: "failed to find suitable GL configuration."

While glxinfo and eglinfo verify that Mesa 26.2.1 is loaded and recognizes the Intel HD Graphics 6000 (BDW GT3) device, client applications attempting to query or bind EGL configurations fail across the board. Rolling back to system generation 36 (ffb3c9b) completely resolves the issue.

### Steps to reproduce

1. Update NixOS to a generation based on 26.11.20260826.9fbb54b (e.g., kernel 6.18.46).

2. Attempt to launch any GPU-accelerated terminal (kitty, ghostty, alacritty) [launched in vscode terminal].

3. Applications terminate immediately at context creation.

### Expected behaviour

Mesa should provide valid EGL/GL configurations to client applications, allowing GPU-accelerated terminals to initialize and create windows normally.

### Screenshots

_No response_

### Relevant log output

```console
Kitty error output:

$kitty
[0.547] [glfw error 65542]: EGL: No EGLConfigs returned
[0.547] [glfw error 65545]: EGL: Failed to find a suitable EGLConfig
[0.605] Traceback (most recent call last):
  File "/nix/store/6lv0hrjw5kvl8dkvkcnc4cfalhzfxplx-kitty-0.48.2/bin/../lib/kitty/kitty/main.py", line 618, in main
    kitty_main(called_from_panel)
  ...
  File "/nix/store/6lv0hrjw5kvl8dkvkcnc4cfalhzfxplx-kitty-0.48.2/bin/../lib/kitty/kitty/main.py", line 310, in _run_app
    window_id = create_os_window(...)
OSError: Failed to create GLFWwindow. This usually happens because of old/broken OpenGL drivers. kitty requires working OpenGL 3.1 drivers.

$ glxinfo | grep "OpenGL version" 
OpenGL version string: 4.6 (Compatibility Profile) Mesa 26.2.1 

# Snippet from eglinfo
EGL API version: 1.5
EGL vendor string: Mesa Project
OpenGL core profile vendor: Intel
OpenGL core profile renderer: Mesa Intel(R) HD Graphics 6000 (BDW GT3)
OpenGL core profile version: 4.6 (Core Profile) Mesa 26.2.1

# output from ghostty
$ghostty
info: renderer=renderer.generic.Renderer(renderer.OpenGL)
info(gtk): GTK version build=4.22.4 runtime=4.22.4
warning(gtk_ghostty_surface): failed to make GL context current: No EGL configuration available
warning(gtk_ghostty_surface): this error is almost always due to a library, driver, or GTK issue

# output from alacritty
$alacritty
Error: "failed to find suitable GL configuration."
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.46-xanmod1, NixOS, 26.11 (Zokor), 26.11.20260826.9fbb54b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/mathewelhans/.config/nix/nix.conf:/nix/store/ql1cb04k3igq2d21wr17j4slxsr2kh7z-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/mathewelhans/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/mathewelhans/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/mathewelhans/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/0fc8mbpkqyva029x47v3y4zbmbf4bkzl-lix-2.95.2/share`
 - nixpkgs: `/nix/store/ww3132d3ajq53n9xx2s8mic73jk91j4r-source`

### Notify maintainers
@K900  @vcunat 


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
GitHub: https://github.com/NixOS/nixpkgs/issues/557626
