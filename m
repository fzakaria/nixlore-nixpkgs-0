From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netbird: ERROR: pattern Name=NetBird doesn't match anything in file '.../netbird.desktop'
Date: Sun, 10 Aug 2025 07:46:53 +0000
Message-ID: <432454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432454
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

It appears as if https://github.com/NixOS/nixpkgs/pull/431960 broke installation of the netbird service.  The `Name` attribute in the desktop file does not match the `Name` the derivation tries to `substitute`: https://github.com/NixOS/nixpkgs/pull/431960/files#diff-204e119a2f9c1304cd73a45d76b2511efd3e16049394aca61096ff1a1a317d72R313

### Steps to reproduce

```nix
services.netbird = {
  ui.enable = true;
  clients.default = {
    name = "netbird";
    port = 51820;
  };
};
```

### Expected behaviour

Installs without errors

### Screenshots

_No response_

### Relevant log output

```console
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
substituteStream() in derivation netbird-0.49.0-wrapper-netbird: ERROR: pattern Name=NetBird doesn't match anything in file '/nix/store/khdzp554mgcr3csmyf1jp36lbw1jjfvh-netbird-0.49.0/share/applications/netbird.desktop'
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.11 (Xantusia), 25.11.20250806.c2ae88e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/l98x43ylm65fckcml3fmcsxlyf748qkc-source`

### Notify maintainers

@saturn745 @LoCrealloc 

Plus: @nazarewk @drupol as authors and approvers of https://github.com/NixOS/nixpkgs/pull/431960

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
GitHub: https://github.com/NixOS/nixpkgs/issues/432454
