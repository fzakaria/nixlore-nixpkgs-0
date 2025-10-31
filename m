From: "CrazyChaoz" <CrazyChaoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox: screensharing broken
Date: Fri, 31 Oct 2025 19:06:37 +0000
Message-ID: <457331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457331
X-GitHub-Login: CrazyChaoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When trying to share my screen or select windows I can only select "entire screen", which in turn is just a black screen.

`dbus-monitor` only shows firefox trying to inhibit `org.freedesktop.ScreenSaver`, but nothing related to `ScreenCast` (very little lines in general)

`google-chrome` on the other hand properly starts everything, and its calls for stuff like `org.freedesktop.impl.portal.desktop.cosmic` to get `path=/org/freedesktop/portal/desktop; interface=org.freedesktop.impl.portal.ScreenCast; member=SelectSources`; everything works properly

### Steps to reproduce

1. start firefox
2. go to https://mozilla.github.io/webrtc-landing/gum_test.html
3. observe

### Expected behaviour

same as in chrome; screen gets shared

### Screenshots

Firefox:
https://github.com/user-attachments/assets/869ac561-9e83-4527-97f0-cc4cda4f7941

Chrome:
https://github.com/user-attachments/assets/0c8e79eb-2685-450f-b312-c6932819be07

### Relevant log output
```console

```
### Additional context

I am using the COSMIC DE, I have tested screensharing in `google-chrome` and `zoom-us` , both working as expected.

this bug also happens in `firefox-esr` and `firefox-beta`

the only other machine i tested with is running arch linux + kde, there screensharing works

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.55, NixOS, 25.11 (Xantusia), 25.11.20251028.08dacfc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/p6gvrb36n5dh0cdg6d77rkpapy5kc0gq-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/457331
