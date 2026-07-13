From: "secretmango" <secretmango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syncplay: fails to open media, bwrap, fseccomp have insecure permissions
Date: Mon, 13 Jul 2026 22:42:27 +0000
Message-ID: <541617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541617
X-GitHub-Login: secretmango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

syncplay invokes MPV which fails to open a video file, everything else seems to work.


### Steps to reproduce

launch syncplay with MPV, open a video file with it

I used syncplay on NixOS before and it worked, though I was not presenter (controlling video playback)

### Expected behaviour

should work, it works on Windows and worked before

### Screenshots

_No response_

### Relevant log output

```console
$ syncplay
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
union.general: Loaded style "breeze" from cached data
Error: dumpable process
Remove read permission on fseccomp executable
Warning: /usr/bin/bwrap was not disabled
Error: dumpable process
Remove read permission on fseccomp executable
Error: dumpable process
Remove read permission on fsec-optimize executable
Error: dumpable process
Remove read permission on fseccomp executable
Warning: /usr/bin/bwrap was not disabled
Error: dumpable process
Remove read permission on fseccomp executable
Error: dumpable process
Remove read permission on fsec-optimize executable
distQObject::killTimer: Timers cannot be stopped from another thread
QObject::killTimer: Timers cannot be stopped from another thread
QObject::startTimer: Timers cannot be started from another thread
QObject::startTimer: Timers cannot be started from another thread
This plugin supports grabbing the mouse only for popup windows
This plugin supports grabbing the mouse only for popup windows
```

### Additional context

this might be related to this bug https://github.com/NixOS/nixpkgs/issues/535787

but the error seems very different

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.11 (Zokor), 26.11.20260705.d407951`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ifpab9hxqmk2biwy594da8ipxzsp3y4s-source`


### Notify maintainers

syncplay: @Assistant 
libseccomp: @thoughtpolice 
bwrap: @dotlambda 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/541617
