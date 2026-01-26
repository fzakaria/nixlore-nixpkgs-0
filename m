From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: util-linux: whereis cannot find NixOS manpages
Date: Mon, 26 Jan 2026 22:54:26 +0000
Message-ID: <484198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484198
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

From `man man`:

> man -f smail
           Lookup the manual pages referenced by smail and print out the short descriptions of any found.  Equivalent to whatis smail.

NixOS's version of `man` is patched to include additional locations for manpages.
`whereis` is not patched, and only looks for manpages in `$MANPATH` and hardcoded directories (ex. `/usr/share/man`).
NixOS does not store its manpages under `/usr/share`, so attempting to use `whereis -m` will not succeed.

### Steps to reproduce

```bash
$ [[ -v MANPATH ]] || echo unset
unset
$ man ls
*shows manpage*
$ man -f ls
ls (1)               - list directory contents
ls (1p)              - list directory contents
$ whereis ls
ls: /nix/store/d75200gb22v7p0703h5jrkgg8bqydk5q-coreutils-9.8/bin/ls /nix/store/f2f58zdczc9iihw1dfjc16rcrkcig0r3-system-path/bin/ls
$ whereis -m ls
ls:
```

### Expected behaviour

`whereis`'s manpage lookup should work on NixOS

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

The `man-db` NixOS package has patches to make it work under NixOS; something similar may need to be done here.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.6, NixOS, 26.05 (Yarara), 26.05.20260123.c5296fd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/8hx8jwa24q6rkzhca9iqy5ckk9rbphi1-source`

### Notify maintainers

@numinit 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/484198
