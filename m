From: "AchmadFathoni" <AchmadFathoni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gimp: text tool is missing icon in KDE Plasma
Date: Tue, 07 Jul 2026 04:03:58 +0000
Message-ID: <539142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539142
X-GitHub-Login: AchmadFathoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

GIMP 3 missing some icons (bold, italict, ect.) in text tool pop-out modal.

### Steps to reproduce

1. Create new file in GIMP
2. Select "Text Tool"
3. Drag an area on canvas
4. Icons for bold, italic, etc is missing so I muss hover my mouse on it to see what it is.

### Expected behaviour

The GIMP should show proper icon.

### Screenshots

https://github.com/user-attachments/assets/44454f34-0286-4063-8f3d-3a009c46d957

### Relevant log output
```console
❯ G_MESSAGES_DEBUG=all GTK_DEBUG=icontheme gimp 2>&1 | grep -i "format-text"
Gtk-Message: 10:55:55.994: 	lookup name: format-text-bold-symbolic-ltr
Gtk-Message: 10:55:55.994: 	lookup name: format-text-bold-symbolic
Gtk-Message: 10:55:55.994: 	lookup name: format-text-bold-symbolic-ltr
Gtk-Message: 10:55:55.994: 	lookup name: format-text-bold-symbolic
Gtk-Message: 10:55:55.994: 	lookup name: format-text-bold-ltr
Gtk-Message: 10:55:55.994: 	lookup name: format-text-bold
Gtk-Message: 10:55:55.994: 	lookup name: format-text-italic-symbolic-ltr
Gtk-Message: 10:55:55.994: 	lookup name: format-text-italic-symbolic
Gtk-Message: 10:55:55.994: 	lookup name: format-text-italic-symbolic-ltr
Gtk-Message: 10:55:55.994: 	lookup name: format-text-italic-symbolic
Gtk-Message: 10:55:55.994: 	lookup name: format-text-italic-ltr
Gtk-Message: 10:55:55.994: 	lookup name: format-text-italic
Gtk-Message: 10:55:55.994: 	lookup name: format-text-underline-symbolic-ltr
Gtk-Message: 10:55:55.994: 	lookup name: format-text-underline-symbolic
Gtk-Message: 10:55:55.994: 	lookup name: format-text-underline-symbolic-ltr
Gtk-Message: 10:55:55.994: 	lookup name: format-text-underline-symbolic
Gtk-Message: 10:55:55.994: 	lookup name: format-text-underline-ltr
Gtk-Message: 10:55:55.994: 	lookup name: format-text-underline
Gtk-Message: 10:55:55.995: 	lookup name: format-text-strikethrough-symbolic-ltr
Gtk-Message: 10:55:55.995: 	lookup name: format-text-strikethrough-symbolic
Gtk-Message: 10:55:55.995: 	lookup name: format-text-strikethrough-symbolic-ltr
Gtk-Message: 10:55:55.995: 	lookup name: format-text-strikethrough-symbolic
Gtk-Message: 10:55:55.995: 	lookup name: format-text-strikethrough-ltr
Gtk-Message: 10:55:55.995: 	lookup name: format-text-strikethrough
```
### Additional context

The adwaita-icon-theme is already on gimp `default.nix`. Two fixes alternative:
1. Install adwaita-icon-theme manually on `home.nix`.
2. Run gimp with additional info `XDG_DATA_DIRS=/nix/store/w0h810i9z541ign43w8hbzld6p37b6n9-adwaita-icon-theme-50.0/share:$XDG_DATA_DIRS gimp`

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.37, NixOS, 26.05 (Yarara), 26.05.20260704.a50de1b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/dglci4hwjqyasa8lkl7ppljmv5aw1viz-source`
```
### Notify maintainers

@jtojnar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/539142
