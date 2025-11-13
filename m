From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/system-path: files from propagated outputs, like `terminfo`, are superceded by their namesakes from `corePackages`
Date: Thu, 13 Nov 2025 19:44:39 +0000
Message-ID: <461348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461348
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

If I just put any terminal package (all of which have separate propagated `terminfo` outputs) into `systemPackages`, and Ncurses has a terminfo of the same name, the Ncurses file gets linked in the end.

### Steps to reproduce

```nix
{pkgs, ...}:
{
  environment.systemPackages = [alacritty];
}
```

```console
$ realpath result/etc/terminfo/a/alacritty
/nix/store/s58723hvjaaq0qs3h61mn64mwp7044wj-ncurses-6.5/share/terminfo/a/alacritty
```

---
```nix
{pkgs, ...}:
{
  environment.systemPackages = [
    alacritty
    alacritty.terminfo
    # or a `symlinkJoin` that includes both the terminal and its terminfo
  ];
}
```
```console
$ realpath result/etc/terminfo/a/alacritty
/nix/store/idnkqdhlllkf090zbwb4z177xwlr0xgs-alacritty-0.16.1-terminfo/share/terminfo/a/alacritty
```

### Expected behaviour

Terminfo files from `terminfo` outputs shouldn't be overriden by Ncurses' ones

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

One of cases where it might matter: ST, patched with [undercurl](https://st.suckless.org/patches/undercurl). It's one of the patches that edits the terminfo, adding an undercurl capability. When I put `st.override {...}` into my `systemPackages`, I expect that terminfo to be available. But instead it uses the undercurl-less terminfo from Ncurses.

Also terminfos provided by Ncurses might not be up-to-date.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251105.ae814fd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/mdf5s0a86b7lnh38b71mkgzz5ca9f8gm-source`



### Notify maintainers

oof, i don't even know whom to call, let it be folks from Alacritty (@r-vdp), Kitty (@leiserfg) and ST (@Qusic)

maybe also @nikstur who introduced `environment.corePackages`, just in case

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
GitHub: https://github.com/NixOS/nixpkgs/issues/461348
