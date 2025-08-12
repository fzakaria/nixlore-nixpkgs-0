From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pkgs.releaseTools.debBuild`: Debian and Ubuntu images do not build
Date: Tue, 12 Aug 2025 07:00:52 +0000
Message-ID: <433008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433008
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Following the [Nixpkgs guide](https://wiki.nixos.org/wiki/Nixpkgs/Building_RPM_DEB_with_nixpkgs), it seems like the disk images in nixpkgs (`pkgs.vmTools.diskImageFuns.<distro>`) will work as inputs to `pkgs.releaseTools.debBuild`.

### Steps to reproduce

Try building the following derivation:
```nix
pkgs.releaseTools.debBuild {
    diskImage = pkgs.vmTools.diskImageFuns.debian12x86_64 {};
    diskImageFormat = "qcow2";
    src = pkgs.ncurses.src;
    name = "ncurses-deb";
    buildInputs = [];
    meta.description = "No descr";
};
```
### Expected behaviour

The derivation properly builds

### Screenshots

_No response_

### Relevant log output
```console
$ nix build .#ncurses
warning: Git tree '/home/skye/packages' is dirty
error: builder for '/nix/store/qj4p4qi80wljc5fsk1alxzs0kx4d7589-ncurses-deb-debian-12.2-bookworm-amd64.drv' failed with exit code 127;
       last 1 log lines:
       > /nix/store/4f6rq6a383g3q2gk7ryd24qs44kqqrmk-functions.sh: line 15: mkdir: command not found
       For full logs, run:
         nix log /nix/store/qj4p4qi80wljc5fsk1alxzs0kx4d7589-ncurses-deb-debian-12.2-bookworm-amd64.drv
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87.2-microsoft-standard-WSL2, NixOS, 25.11 (Xantusia), 25.11.20250809.85dbfc7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-24.11, nixos-wsl"`
 - nixpkgs: `/nix/store/c39q7pww80997lz0fyqxpvsr29q6f7ld-source`

### Notify maintainers

I don't believe either module has a maintainer.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/433008
