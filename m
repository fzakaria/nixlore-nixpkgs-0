From: "Sean1708" <Sean1708@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fira-sans 4.301: package installs macOS trash files, which are picked up by some applications as malformed font files
Date: Thu, 19 Mar 2026 17:53:53 +0000
Message-ID: <501375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501375
X-GitHub-Login: Sean1708
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The `$out/share/fonts/opentype` and `$out/share/fonts/truetype` directories contain a series of macOS trash files. Since these files have the same name as the equivalent font file but are prepended by `._` (e.g. `._FiraSans-Light.otf`) they get checked by some GUI toolkits and cause issues (at the very least it is causing a bunch of very annoying log messages in iced-based apps).

The workaround is simple, just:

```
fira-sans.overrideAttrs (previousAttrs: {
  src = lib.cleanSourceWith {
    src = previousAttrs.src;
    filter = path: _: !(lib.hasPrefix "._" (baseNameOf path));
  };
})
```
I guess this is technically an upstream issue, but I can't find anywhere to report it upstream. I also appreciate that it's a super-low priority issue because it's not causing any actual bugs, and has a simple workaround, but it felt like someone with some power should be aware of it.

### Steps to reproduce

Install the fira-sans package.

### Expected behaviour

Package doesn't install macOS trash files.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.17, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.1`
 - nixpkgs: `/nix/store/2dq7fygjqxv4k5173kr1b6vimi38jjsb-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/501375
