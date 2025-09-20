From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ivan: Crash on "Start Game"
Date: Sat, 20 Sep 2025 20:50:03 +0000
Message-ID: <444770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444770
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Ivan 0.59 crashes when selecting `1. Start Game`

### Steps to reproduce

1. `nix run nixpkgs#ivan`
1. Select "1. Start Game" on the main menu (just hit `Enter`)

### Expected behaviour

Game starts and I can play :)

### Screenshots

_No response_

### Relevant log output

```console
Thread 1 "ivan" received signal SIGSEGV, Segmentation fault.
0x00007ffff768e48e in rewind () from /nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib/libc.so.6
(gdb) bt
#0  0x00007ffff768e48e in rewind () from /nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib/libc.so.6
#1  0x000000000077b9f2 in iosystem::StringQuestion(festring&, festring const&, v2, int, unsigned long, unsigned long, bool, bool, bool (*)(int, festring&)) ()
#2  0x00000000006608da in game::Init(festring const&) ()
#3  0x0000000000523957 in main ()
```

### Additional context

Possibly due to a missing/corrupted default player name string.
The game also crashes when attempting to change that in the settings.

It could be a packaging issue as the game might be trying to access the user's name in a way that's not supported in NixOS?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.44-xanmod1, NixOS, 25.11 (Xantusia), 25.11.20250830.d7600c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source`

### Notify maintainers

This package has no maintainers :sad_face:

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
GitHub: https://github.com/NixOS/nixpkgs/issues/444770
