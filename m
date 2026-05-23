From: "LucasOe" <LucasOe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.displayManager.gdm: GDM shows black screen after updating to 50.0
Date: Sat, 23 May 2026 12:02:47 +0000
Message-ID: <523332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523332
X-GitHub-Login: LucasOe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

After updating to Gnome/GDM 50.0, I see a black screen, showing only a static underscore, when using GDM with `services.displayManager.gdm.enable = true;`.

### Steps to reproduce

1. Update to nixos-unstable f83fc3c307e74bc5fd5adb7eb6b8b13ffd2a36e1
2. Set `services.displayManager.gdm.enable = true;` and `services.displayManager.defaultSession = "niri";`

Note that I'm not using the Gnome Desktop Environment, only GDM. The full steps to reproduce this issue are hard to debug for me without being able to enter a desktop session.

### Expected behaviour

GDM should show a login screen.

### Screenshots

_No response_

### Relevant log output

```console
May 23 13:13:31 tamas gdm-wayland-session[2046]: Gdm: Running wayland session
May 23 13:13:31 tamas gdm-wayland-session[2046]: Gdm: could not start session: Failed to execute child process “gnome-session” (No such file or directory)
May 23 13:13:31 tamas /nix/store/gb332vacsfns7j6jwbmjc6lmc0f721xv-gdm-50.0/libexec/gdm-wayland-session[2046]: Unable to run session
May 23 13:13:31 tamas gdm-launch-environment][2018]: Gdm: GdmSessionWorker: child (pid:2046) done (status:70)
May 23 13:13:31 tamas gdm-launch-environment][2018]: Gdm: GdmSessionWorker: uninitializing PAM
May 23 13:13:31 tamas gdm-launch-environment][2018]: Gdm: GdmSessionWorker: state NONE
May 23 13:13:31 tamas gdm[1764]: Gdm: GdmSession: Emitting 'session-exited' signal with exit code '70'
May 23 13:13:31 tamas gdm[1764]: Gdm: GdmSession: stopping conversation gdm-launch-environment
May 23 13:13:31 tamas gdm[1764]: Gdm: GdmSessionWorkerJob: Stopping job pid:2018
May 23 13:13:31 tamas gdm[1764]: Gdm: GdmCommon: sending signal 15 to process 2018
May 23 13:13:31 tamas gdm[1764]: Gdm: GdmDisplay: Greeter exited: 70
May 23 13:13:31 tamas gdm[1764]: Gdm: GdmDisplay: initiating display self-destruct
May 23 13:13:31 tamas gdm[1764]: Gdm: GdmDisplay: Session never registered, failing
May 23 13:13:31 tamas gdm[1764]: Gdm: GdmSession: Disposing session
May 23 13:13:31 tamas gdm[1764]: Gdm: GdmSession: Closing session
May 23 13:13:31 tamas gdm[1764]: Gdm: GdmSession: Stopping all conversations
May 23 13:13:31 tamas gdm-launch-environment][2018]: Gdm: GdmSessionWorker: could not ping daemon: The connection is closed
May 23 13:13:31 tamas gdm-launch-environment][2018]: Gdm: Worker finished
May 23 13:13:31 tamas gdm[1764]: Gdm: GdmLocalDisplayFactory: display status changed: 5
May 23 13:13:31 tamas gdm[1764]: Gdm: GdmLocalDisplayFactory: maximum number of display failures reached. Giving up.
```

### Additional context

The actual failure appears to be that `gnome-session` cannot be executed.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.18.32, NixOS, 26.05 (Yarara), 26.05.20260521.f83fc3c`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.7`
- nixpkgs: `/nix/store/1hb1glkkpl6vjjpfrwzmvjyvhcyqfxfk-source`

### Notify maintainers

@bobby285271 @dasj19 @hedning @jtojnar @vitorpavani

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
GitHub: https://github.com/NixOS/nixpkgs/issues/523332
