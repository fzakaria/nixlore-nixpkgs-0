From: "mbtns" <mbtns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pcloud: fails to start on NixOS 26.05 with missing EGL libraries
Date: Sat, 06 Jun 2026 10:03:12 +0000
Message-ID: <528746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528746
X-GitHub-Login: mbtns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The pCloud package fails to launch properly on NixOS 26.05 (upgraded from 25.11) with missing graphics library errors. The application starts but cannot render its GUI and the settings interface remains inaccessible unless launched from terminal. Additionally, pCloud Drive fails to mount as a FUSE filesystem.

### Steps to reproduce

1. Install pcloud package on NixOS 26.05 (or nixos-unstable as of June 2026)
2. Launch pCloud from terminal: pcloud
3. Observe error messages about missing libEGL.so.1

### Expected behaviour

pCloud should launch successfully, display the settings interface, and mount the FUSE drive without errors.

### Screenshots

_No response_

### Relevant log output

```console
pcloud
[12675:0606/114429.379126:ERROR:ui/gl/angle_platform_impl.cc:42] Display.cpp:1093 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[12675:0606/114429.379191:ERROR:ui/gl/egl_util.cc:92] EGL Driver message (Critical) eglInitialize: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[12675:0606/114429.379209:ERROR:ui/gl/gl_display.cc:639] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[12675:0606/114429.380658:ERROR:components/viz/service/main/viz_main_impl.cc:189] Exiting GPU process due to errors during initialization
```

### Additional context

- Worked on NixOS 25.11 (stable) — this is a regression in the 26.05 / unstable release
- I had a similar issue previously on Fedora 43→44 — FUSE mounting failed due to missing fusermount dependency; resolved by explicitly adding fuse library to dependencies
- Suspected root cause: The pcloud package is missing critical OpenGL/graphics dependencies in its buildInputs:
        ** libGL (OpenGL support)
        ** libEGL (EGL graphics interface)
        ** libxkbcommon (keyboard input)
        ** mesa (GPU drivers)
        ** These should be added to buildInputs and included in the wrapper script's LD_LIBRARY_PATH

The package source shows these are not declared despite pCloud being an Electron-based application that requires graphics rendering.

Not sure if relevant, but I use the following systemd service to autolaunch it, as Gnome autostart breaks when path is updated with new NixOS build: 

`  systemd.user.services.pcloud = {
    description = "Start pCloud on GNOME login";
    wantedBy = [ "graphical-session.target" ];  # Changed from graphical>
    after = [ "graphical-session.target" ];     # Also changed here
    enable = true;
    serviceConfig = {
      Type = "simple";
      ExecStart = "/etc/profiles/per-user/${mainUser}/bin/pcloud";
#      ExecStart = "/etc/profiles/per-user/USERNAME/bin/pcloud";
      Restart = "on-failure";
      RestartSec = 5;
      StandardOutput = "journal";
      StandardError = "journal";
    };
  };`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.11 (Zokor), 26.11.20260531.331800d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/3a2vdn5i7vd2wl654xs8nb52jf1v6cbh-source`

### Notify maintainers

@Patryk27 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/528746
