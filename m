From: "panicrune" <panicrune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/programs.niri: screenshare breaks when using `.useNautilus = false;`
Date: Tue, 27 Jan 2026 11:00:46 +0000
Message-ID: <484351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484351
X-GitHub-Login: panicrune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

xdg-desktop-portal-gnome doesn't start when `programs.niri.useNautilus = false;` is used.
This causes screenshare not to work and might cause other portal related issues.

### Steps to reproduce

1. prove it works in the first place: enable niri `programs.niri.enable` and start a proper niri-session (check see the portal for picking screenshare works e.g. via firefox [webrtc sample screenshare](https://webrtc.github.io/samples/src/content/getusermedia/getdisplaymedia/)
2. reproduce the issue: set `programs.niri.useNautilus = false;` (it defaults to true),reboot to avoid portal state (stopping and starting the niri-session might be sufficient but I haven't tried that); try the screen share again

### Expected behaviour

useNautilus should not affect screenshare one way or the other

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

i have debugged the issue and have found a fix, i will create a PR shortly and link the issue

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.66, NixOS, 25.11 (Xantusia), 25.11.20260120.3ceaaa8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/x2r24fmnvsmcb8sz2fqszbnp72v14hs2-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/484351
