From: "jazzpi" <jazzpi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: moserial: Settings schema 'org.gtk.Settings.FileChooser' is not installed
Date: Thu, 30 Oct 2025 14:15:37 +0000
Message-ID: <456998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456998
X-GitHub-Login: jazzpi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

`moserial` fails to launch:

```sh
$ nix-shell -p moserial
$ moserial

(moserial:247001): GLib-GIO-ERROR **: 15:11:03.438: Settings schema 'org.gtk.Settings.FileChooser' is not installed
Trace/breakpoint trap      (core dumped) moserial
```

Adding the GTK `gsettings-schemas` folder to `$XDG_DATA_DIRS` fixes this:

```sh
$ XDG_DATA_DIRS="$XDG_DATA_DIRS:$(realpath $(nix eval --raw nixpkgs#gtk3)/share/gsettings-schemas/*)" moserial
```

### Steps to reproduce

1. Start a shell with `nix-shell -p moserial`
2. Run `moserial`

### Expected behaviour

moserial should start.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Looks like the same issue as in #111368.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.55, NixOS, 25.11 (Xantusia), 25.11.20251025.6a08e6b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source`

### Notify maintainers

@linsui 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/456998
