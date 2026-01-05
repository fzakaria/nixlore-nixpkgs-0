From: "jeLee6gi" <jeLee6gi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: passage: getopt not available in PATH in wrapper
Date: Mon, 05 Jan 2026 17:08:09 +0000
Message-ID: <477216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477216
X-GitHub-Login: jeLee6gi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When you run `passage` without a TTY (e.g. in passwordCmd of `imapnotify` or in passff-host), `passage` fails due to `getopt` not being available in `PATH` in the wrapper

https://github.com/NixOS/nixpkgs/blob/fb7944c166a3b630f177938e478f0378e64ce108/pkgs/by-name/pa/passage/package.nix#L42-L63

I was able to fix it on my end by simply including `getopt` in `extraPath` (see PR #477217)

### Steps to reproduce

Assuming you have `passage` set up with an identity, you should be able to run `passage` in a minimal environment and trigger the bug like this:
```
env -i HOME=$HOME $(which passage)
```

### Expected behaviour

`passage` finds `getopt` in its PATH

### Screenshots

_No response_

### Relevant log output

```console
/nix/store/gc796vnly5azha7npz2x11a9f9y2909j-passage-1.7.4a2/bin/.passage-wrapped: line 300: getopt: command not found
```

### Additional context

The issue goes away on my end if I just add `getopt` to `extraPath`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20260102.fb7944c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(simon): `"home-manager-23.05.tar.gz"`
 - channels(root): `"nixos-23.05, nixos-unstable"`
 - nixpkgs: `/nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source`

### Notify maintainers

@KAction @Ma27  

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
GitHub: https://github.com/NixOS/nixpkgs/issues/477216
