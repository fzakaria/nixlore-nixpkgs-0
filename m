From: "Welrand" <Welrand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postman: App hangs with 'No GSettings schemas are installed on the system' error
Date: Fri, 27 Mar 2026 18:05:28 +0000
Message-ID: <504180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504180
X-GitHub-Login: Welrand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Hangs when trying to use FileChooser (at least). Could be fixed by providing GSETTINGS_SCHEMA_DIR with gtk3 gsettings-schemas, for example when running app with:

GSETTINGS_SCHEMA_DIR=/nix/store/zpnvy2vjd2sb7p9dysqakd7h2pf6ackj-gtk+3-3.24.51/share/gsettings-schemas/gtk+3-3.24.51/glib-2.0/schemas postman

or by wrapping package like this:

    (enjail (pkgs.symlinkJoin {
      name = "${pkgs.postman}-gsettings-schemas-fixed";
      paths = [ pkgs.postman ];
      buildInputs = [ pkgs.makeWrapper ];
      postBuild = "wrapProgram $out/bin/postman --set GSETTINGS_SCHEMA_DIR ${pkgs.gtk3}/share/gsettings-schemas/gtk+3-${pkgs.gtk3.version}/glib-2.0/schemas";
    }) "postman")

### Steps to reproduce

- install pkgs.postman from "github:NixOS/nixpkgs/nixos-unstable"
- run via binary or .desktop file
- open menu>file>import or press ctrl+o
- press "select files or folders"
- app hangs

### Expected behaviour

- install pkgs.postman from "github:NixOS/nixpkgs/nixos-unstable"
- run via binary or .desktop file
- open menu>file>import or press ctrl+o
- press "select files or folders"
- file chooser opens

### Screenshots

https://github.com/user-attachments/assets/36965f1b-d4b4-4786-b7c5-0deaca347fe6

### Relevant log output
```console
(postman:707221): GLib-GIO-ERROR **: 20:01:20.298: No GSettings schemas are installed on the system
```
### Additional context

May not be the issue on actual desktop environments like KDE or GNOME.

Just in case, here is dotfiles: https://github.com/NemurenaiDev/dotfiles

### System metadata

~ ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.19, NixOS, 26.05 (Yarara), 26.05.20260324.46db2e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/fvb3fhm8c193i6692v5223bxpa5w2nv7-source`

### Notify maintainers

@Craftzman7 @evanjs @johnrichardrinehart @tricktron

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
GitHub: https://github.com/NixOS/nixpkgs/issues/504180
