From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xkeyboard-config: 2.45 broke us-mac layout
Date: Fri, 18 Jul 2025 13:17:12 +0000
Message-ID: <426375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426375
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

xkeyboard-config 2.45 seems to have broken the `us mac` layout (replacing grave and tilde with section and plusminus).

The likely offending commit was:
https://gitlab.freedesktop.org/xkeyboard-config/xkeyboard-config/-/commit/595342a90876efb2f60a488b702ef03f90c62e35

Which was reverted, but has not been released yet:
https://gitlab.freedesktop.org/xkeyboard-config/xkeyboard-config/-/commit/11dbaeb23d06c0d21efe538c90b44ffc8fc3a071


PR with update:
https://github.com/NixOS/nixpkgs/pull/417593


### Steps to reproduce

services.xserver.layout = "us";
services.xserver.xkbVariant = "mac";

### Expected behaviour

backtick and tilde should be bound correctly, like in 2.44

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.7, NixOS, 25.11 (Xantusia), 25.11.20250718.ad20a35`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - channels(sgo): `""`
 - nixpkgs: `/nix/store/8zwypxq5igwjlmlyri2wwjqn6nb1dhxs-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/426375
