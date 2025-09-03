From: "mirror230469" <mirror230469@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: profanity: 101th history line (Buffer?) always get deleted
Date: Wed, 03 Sep 2025 16:54:52 +0000
Message-ID: <439909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439909
X-GitHub-Login: mirror230469
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

After upgrading the profanity from v0.14.0 to v0.15.0 or v0.15.1 (overlay with nixos-unstable channel), I cannot scroll up above the 100th history
line by pressing PAGEUP. The 101th history line keep getting deleted by profanity when new message comes in.
This is the error message in `profantiy.log` everytime it delete the 101th history line.

```
prof: WRN: Ncurses Overflow! From: muc@somexmppaddress/someusername, pos: 99, ID: some-uuid, message: > The actual message from someusername
```
The `someusername` and the `actual message` is from the new incoming message, not the deleted message. but it always shows `pos: 99`


I also reported upstream but it seems no one have the same issue, so I assume this is nixpkgs specific.

https://github.com/profanity-im/profanity/issues/2045

### Steps to reproduce

Install v0.15.0 or v0.15.1,
open profanity
scroll up history by PAGEUP

### Expected behaviour

 scroll up and see the message history properly, without deleting history when new message come in.

### Screenshots

_No response_

### Relevant log output

```console
prof: WRN: Ncurses Overflow! From: muc@somexmppaddress/someusername, pos: 99, ID: some-uuid, message: > The actual message from someusername
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34-hardened1, NixOS, 25.05 (Warbler), 25.05.20250901.7c815e5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, nixos-unstable"`

### Notify maintainers

@devhell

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
GitHub: https://github.com/NixOS/nixpkgs/issues/439909
