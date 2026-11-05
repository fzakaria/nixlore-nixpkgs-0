From: "starkertyp" <starkertyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pi-coding-agent: 1.5.0 is missing a node package
Date: Thu, 05 Nov 2026 21:28:18 +0000
Message-ID: <583791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583791
X-GitHub-Login: starkertyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The update to pi-coding-agent 1.5.0 bumps `@earendil-works/pi-ai` to 1.5.0 as well, which introduces a new dependency to `@earendil-works/pi-schema`, which works fine when building and starting pi but runs into errors when using something like https://pi.dev/packages/pi-subagents

### Steps to reproduce

Not sure if there is an easier reproduction path but I noticed it when using https://pi.dev/packages/pi-subagents and trying to delegate work to a subagent, which silently fails. Pi will then, if asked what happened, report the missing dependency.

### Minimal reproducer

```nix

```

### Expected behaviour

@earendil-works/pi-schema is part of the final result and shipped with pi

### Screenshots

_No response_

### Relevant log output

```console
Run: b047628e-5fc2-4891-a36f-55ef076900f7
Error: Subagent runner startup failed: Cannot find package '@earendil-works/pi-schema'
          imported from .../pi-monorepo/node_modules/@earendil-works/pi-ai/dist/utils/validation.js
State: failed, Process terminal: observed
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.1, NixOS, 26.05 (Yarara), 26.05.20261102.7dcdd87`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/elevader/.config/nix/nix.conf:/home/elevader/.config/kdedefaults/nix/nix.conf:/home/elevader/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/elevader/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/elevader/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/elevader/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/nrv9lwz4as6ph0vxj13qd99fc6gd5fh9-lix-2.94.3/share`
 - channels(elevader): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/pa301fp7kqq70sk5cv2ghyibmnyw43sr-source`

pi 1.5.0 is picked from unstable.

### Notify maintainers

@Munksgaard 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/583791
