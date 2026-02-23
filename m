From: "BCVerdouw" <BCVerdouw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/steam: Multiplayer games fail to host or join
Date: Mon, 23 Feb 2026 15:48:29 +0000
Message-ID: <493371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493371
X-GitHub-Login: BCVerdouw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When playing certain Steam games (tested with Windrose Demo and Log Riders), multiplayer does not work on NixOS. 

Symptoms differ by game:
- Windrose: attempting to host eventually returns to the main menu.
- Log Riders: hosting a session hangs infinitely on a loading screen.

This occurs with both:
- programs.steam.enable = true
- The Flatpak version of Steam

Other environments on the same hardware/network work correctly:
- Steam Deck
- EndeavourOS liveboot

I could not identify a better category than the Steam package, but the root cause may involve NixOS networking/runtime configuration.

### Steps to reproduce

1. Install Steam via `programs.steam.enable = true;`
2. Install the Windrose Demo
3. Attempt to host a multiplayer session

### Expected behaviour

The multiplayer session should start successfully, allowing other players to join.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

- Firewall on/off does not affect the outcome
- Sysctl/network tweaks have been tried without effect
- Flatpak Steam shows the same problem
- EndeavourOS liveboot with same host and network works

I can provide sysctl diffs, module lists, etc. on request.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.13, NixOS, 25.11 (Xantusia), 25.11.20260220.c217913`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/59c65vmrl55gcgqaam9pxrcvqkrgvd9g-source`

### Notify maintainers

@Atemu 
@K900 
@mkg20001 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/493371
