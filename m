From: "eslam-vosaif" <eslam-vosaif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME on Unstable: Severe app launch delay for Electron apps (Brave, VSCode) when started from application grid
Date: Tue, 14 Oct 2025 15:32:10 +0000
Message-ID: <451979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451979
X-GitHub-Login: eslam-vosaif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

On NixOS Unstable with the GNOME desktop environment, Electron-based applications (e.g., Brave, VSCode) exhibit a significant startup delay of 15-30 seconds.

Specifically, the application window appears on screen almost instantly, but its corresponding icon does not appear in the GNOME Dock until after the delay. The application is unusable via the Activities overview during this period.

This behavior is **exclusive** to launching applications from the GNOME application grid (i.e., via D-Bus activation). Launching the exact same application from a terminal, a keyboard shortcut, or any other interactive shell context results in a normal, instantaneous startup where the icon appears immediately.


### Steps to reproduce

1. Install NixOS on the unstable channel with the default GNOME desktop environment enabled (`services.desktopManager.gnome.enable = true;`).
2. Add an Electron-based application to `environment.systemPackages`, for example `pkgs.brave`.
3. Rebuild the system and log into the GNOME (Wayland) session.
4. Open the application grid and click on the Brave browser icon.
5. Observe that the Brave window appears quickly.
6. Observe that the Brave icon does not appear in the Dock for approximately 15-30 seconds.

### Expected behaviour

The application's icon should appear in the GNOME Dock immediately after its window is created, mirroring the instantaneous behavior seen when launching from a terminal.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This issue appears to be caused by an impoverished environment provided to applications during D-Bus activation via `systemd --user`. This prevents the application's wrapper script from functioning correctly, which in turn prevents the app from properly registering its window with Mutter, leading to a timeout.

A comprehensive series of workarounds and configuration changes have been attempted, all of which failed to resolve the issue. This strongly suggests a deeper bug in the interaction between GNOME's activation mechanism and NixOS services on the unstable channel.

**Summary of Failed Attempts:**
- **Package Overlays:** Forcing Wayland-native or XWayland modes via `postFixup` did not solve the delay.
- **System-wide Environment Enrichment:** Injecting `PATH` via `environment.sessionVariables` had no effect.
- **Systemd Service to Import Environment:** Creating a custom `systemd --user` service to hook into `graphical-session.target` and run `systemctl --user import-environment ...` also failed to resolve the delay.

**The Only Successful Workaround:**
The only way to bypass the issue is to completely avoid the standard D-Bus activation path. A custom `.desktop` file with `Exec=gnome-terminal -- /bin/sh -c "brave-browser & exit"` works perfectly, confirming the problem is isolated to the non-interactive activation environment.

### System metadata

this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/87ds8jf53m7n8xscxgkfgwcc8dyj1qki-stdenv-linux
copying path '/nix/store/87ds8jf53m7n8xscxgkfgwcc8dyj1qki-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.52, NixOS, 25.11 (Xantusia), 25.11pre876718.cf3f5c4def3c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/5sihgwkxhhww31c29cz0j0nfk7mv9ryp-nixos/nixos`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/451979
