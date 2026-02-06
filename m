From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linphone: UI scaling issue
Date: Fri, 06 Feb 2026 14:45:32 +0000
Message-ID: <487639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487639
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

On my PC I often have the issue, that the linphone UI is way to small scaled (the text and all ui elements really).
I am currently using the AppImage version (https://github.com/NixOS/nixpkgs/pull/487595) and also tested it in the updated PR for the linphone package (https://github.com/NixOS/nixpkgs/pull/487626).

When starting the binary from the linphone PR, it uses wayland and also is too small scaled:
```
2026-02-06 15:31:19:564 [app] MESSAGE [App]: Display server : wayland
2026-02-06 15:31:19:564 [app] MESSAGE Starting application Linphone (bin: linphone). Version:6.1.0 Os:nixos/25.11 Qt:6.10.1
```
If I use the linphone-bin via the AppImage, then it looks like it uses the xwayland version:
```
2026-02-06 15:26:47:255 [app] MESSAGE [App]: Display server : xcb
2026-02-06 15:26:47:255 [app] MESSAGE Starting application Linphone (bin: linphone). Version:6.1.0 Os:nixos/25.11 Qt:6.10.0
```
In the AppImage version I added `export QT_SCALE_FACTOR=1` to the profile and with that the scale issue seems solved. Using the same env variable does not seem to do anything for the version build in this PR.

Linphone is the only Qt app that I'm using that has this issue. Not really sure why.

### Steps to reproduce

Just starting linphone on niri.
I have 3 outputs (monitors), all with Scale set to 1.
One monitor I have is a tiny one, with a resolution of 1024x600.

### Expected behaviour

The UI being scaled correctly

### Screenshots

Here a screenshot snipped of what I mean with it being to small scaled:

https://github.com/user-attachments/assets/65fa4c97-fcd5-48a0-b24e-8e5bc5983d12

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.8, NixOS, 25.11 (Xantusia), 25.11.20260203.e576e3c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - nixpkgs: `/nix/store/kgp2lkqawayipws2p64flyp06sgzzf0r-source`

### Notify maintainers

@jluttine @Naxdy

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/487639
