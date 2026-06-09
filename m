From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/gdm+gnome: settings global XDG_CONFIG_HOME breaks gnome-login
Date: Tue, 09 Jun 2026 16:14:42 +0000
Message-ID: <529995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529995
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When settings a value for `environment.sessionVariables.XDG_CONFIG_HOME` that is different from the default `$HOME/.config`, GDM will fail to launch gnome-login and will instead launch straight into a regular gnome session with the gdm-greeter user.

Specifically, `gnome-session@gnome.target` is started right away instead of `gnome-session@gnome-login.target`.

This issue only appeared after the recent update to Gnome 50.

### Steps to reproduce

- Set e.g. `environment.sessionVariables.XDG_CONFIG_HOME = "$HOME/config";` (note there is no leading dot in the directory name)
- Try to boot with GDM and Gnome enabled

### Expected behaviour

GDM displays a login screen with user selection as usual.

### Screenshots

_No response_

### Relevant log output

```console
gdm[2580]: Gdm: GdmSession: getting desktop names for file 'gnome-greeter.desktop'
gdm-launch-environment][2590]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LANG=en_US.UTF-8'
gdm-launch-environment][2590]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_CURRENT_DESKTOP=GNOME-Greeter:GNOME'
gdm-launch-environment][2590]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDMSESSION=gnome-greeter'
gdm-launch-environment][2590]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDM_LANG=en_US.UTF-8'
gdm-launch-environment][2590]: Gdm: GdmSessionWorker: Set PAM environment variable: 'DESKTOP_SESSION=gnome-greeter'
gdm-launch-environment][2590]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_DESKTOP=gnome-greeter'
gdm-launch-environment][2590]: Gdm: GdmSessionWorker: start program: /nix/store/hagqbgy796pvffbmzf4ajz9zh48ji5gm-gdm-50.0/libexec/gdm-wayland-session "gnome-session"
gdm-launch-environment][2590]: Gdm: GdmSessionWorker: attempting to change state to SESSION_STARTED
gdm-launch-environment][2590]: Gdm: GdmSessionWorker: opening session for program '/nix/store/hagqbgy796pvffbmzf4ajz9zh48ji5gm-gdm-50.0/libexec/gdm-wayland-session'
gdm-launch-environment][2590]: Gdm: GdmSessionWorker: jumping to VT 1
gdm-launch-environment][2590]: Gdm: GdmSessionWorker: first setting graphics mode to prevent flicker
gdm-launch-environment][2590]: Gdm: GdmSessionWorker: VT mode did not need to be fixed
gdm-launch-environment][2590]: Gdm: GdmSessionWorker: session opened creating reply...
gdm-launch-environment][2590]: Gdm: GdmSessionWorker: state SESSION_STARTED
gdm-launch-environment][2590]: Gdm: GdmSession worker: watching pid 2697
gdm[2580]: Gdm: GdmSession: Emitting 'session-started' signal with pid '2697'
gdm[2580]: Gdm: GdmDisplay: Greeter started
gdm-wayland-session[2697]: Gdm: Enabling debugging
gdm-wayland-session[2697]: Gdm: Running session message bus
gdm-wayland-session[2697]: Gdm: session message bus already running, not starting another one
gdm-wayland-session[2697]: Gdm: Running wayland session
gdm-wayland-session[2697]: Gdm: gdm-wayland-session: Session will register itself
systemd[2648]: Finished Run user-specific NixOS activation.
systemd[2648]: Reached target Main User Target.
systemd[2648]: Startup finished in 453ms.
.gnome-session-[2701]: Starting GNOME session target: gnome-session@gnome.target
```

### Additional context

_No response_

### System metadata

Session broken, can't run this on the affected configuration

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/529995
