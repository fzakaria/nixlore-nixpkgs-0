From: "gregorburger" <gregorburger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wrapQtAppsHook: Discussion: Qt apps crash in gnome-session when file open dialog is requested, fix wrapQtAppsHook instead of all packages?
Date: Mon, 02 Mar 2026 08:22:11 +0000
Message-ID: <495741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495741
X-GitHub-Login: gregorburger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

25.11

### Describe the bug

There are several Qt apps that crash in gnome-session when a file dialog is requested. This happens because Qt tries to integrate into the desktop environment by using the native file dialog if possible. This causes then a crash with the error: 
> (qtcreator:8838): GLib-GIO-ERROR **: 08:21:17.348: Settings schema 'org.gtk.Settings.FileChooser' is not installed

I saw several different types of attempts to fix this problem, but each one is just touching the package in the crashing application.

Question: If Qt has a hard dependency on gtk3 schemas in a gnome-session, wouldn't it make sense to extend the qtWrapperArgs to include the missing XDG_DATA_DIRS and fix all packages at once, instead of one-by-one?

### Steps to reproduce

start qtcreator in gnome-session and open project
start vkconfig-gui in gnome-session and save setting to a file


### Expected behaviour

does not crash when opening a file dialog

### Screenshots

_No response_

### Relevant log output

```console
(qtcreator:8838): GLib-GIO-ERROR **: 08:21:17.348: Settings schema 'org.gtk.Settings.FileChooser' is not installed
```

### Additional context

Issues describing that problem:
https://github.com/NixOS/nixpkgs/issues/487961
https://github.com/NixOS/nixpkgs/issues/477406
https://github.com/NixOS/nixpkgs/issues/467783
https://github.com/NixOS/nixpkgs/issues/467263
https://github.com/NixOS/nixpkgs/issues/87667
...

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.70, NixOS, 25.11 (Xantusia), 25.11.6074.fa56d7d6de78`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/jyqf4h6n1wm7kg3qrc5njvvgzkn1m2j5-nixos-25.11/nixos`


### Notify maintainers

@NickCao 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/495741
