From: "septante" <septante@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: joplin-desktop: crashes with `Unknown flag: --enable-wayland-ime=true` error when `NIXOS_OZONE_WL=1` is set
Date: Fri, 08 Aug 2025 01:19:01 +0000
Message-ID: <431900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431900
X-GitHub-Login: septante
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Joplin fails to start, giving the error `Unknown flag: --enable-wayland-ime=true`.

### Steps to reproduce

Run

```bash
NIXOS_OZONE_WL=1 joplin-desktop
``` 

from the terminal, or have 

```nix
environment.sessionVariables.NIXOS_OZONE_WL = "1";
```

in your system config and run `joplin-desktop`.

### Expected behaviour

Joplin should launch normally.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

When running `joplin-desktop --enable-wayland-ime` from the terminal without `NIXOS_OZONE_WL=1` set, Joplin will start normally, ignoring the flag (see https://github.com/laurent22/joplin/issues/10345). The AppImage from the Joplin website also runs normally even with `NIXOS_OZONE_WL=1`.

It seems like Joplin is failing to parse the flag because it is getting `--enable-wayland-ime=true` instead of `--enable-wayland-ime` based on the code [here](https://github.com/laurent22/joplin/blob/dba62386b6067045642c71f817d437ac8380ab8f/packages/lib/utils/processStartFlags.ts#L156), but I'm not sure where the `=true` is being inserted, as it does not appear in the nixpkgs source [here](https://github.com/NixOS/nixpkgs/blob/67bb48c4c8e327417d6d5aa7e538244b209e852b/pkgs/by-name/jo/joplin-desktop/package.nix#L63).

CC: @laurent22 @personalizedrefrigerator


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.38, NixOS, 25.05 (Warbler), 25.05.20250715.32a4e87`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/gx1xw4qcjikfgygmsfj0dm4iahmf6cxk-source`

### Notify maintainers

@HugoReeves @qjoly @yajo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/431900
