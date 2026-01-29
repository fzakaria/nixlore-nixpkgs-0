From: "Anninzy" <Anninzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/uwsm: Could not find entry
Date: Thu, 29 Jan 2026 19:58:00 +0000
Message-ID: <485123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485123
X-GitHub-Login: Anninzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

uwsm doesn't seem to find hyprland.desktop anymore after a flake update.

It would appear hyprland.desktop is added through `services.displayManager.sessionPackages`

Enabling displayManager lets uwsm find hyprland.desktop, I'm guessing that's because it adds `${sessionData.desktops}/share` to `XDG_DATA_DIRS`. I was able to find the .desktop files in there.

.desktop files added through `programs.uwsm.waylandCompositors.<name>` also showed up there, so if displayManager is disabled uwsm can't find those too.

But if displayManager is enabled, tty1 is kinda stuck at `[ OK ] Reached target Graphical Interface.`

Related commits?
https://github.com/NixOS/nixpkgs/commit/9128dd3103ce1305cd8e2d4dde2f249608447b4c
https://github.com/NixOS/nixpkgs/commit/65a8d3d7b679ab1a091146c3dff072f2e92b678c
https://github.com/NixOS/nixpkgs/commit/e49259f4897ca2125de90f7b9eff7b431aea5710

### Steps to reproduce

configuration.nix
```
programs.hyprland = {
  enable = true;
  withUWSM = true;
};
```
tty
```
uwsm select
```
### Expected behaviour

uwsm finds the .desktop file

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

- system: `"x86_74-linux"`
- host os: `Linux 6.12.67, NixOS, 26.05 (Yarara), 26.05.20260126.bfc1b8a`
- multi-user?: `no`
- sandbox: `yes`
- version: `nix-env (Nix) 2.31.3`
- nixpkgs: `not found`

### Notify maintainers

@JohnRTitor
@kai-tub

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/485123
