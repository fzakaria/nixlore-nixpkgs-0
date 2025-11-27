From: "zroug" <zroug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/gdm: Failed to allocate UID for greeter
Date: Thu, 27 Nov 2025 22:50:23 +0000
Message-ID: <465762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465762
X-GitHub-Login: zroug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (25.11)

### Describe the bug

Under the right circumstances, GDM fails to allocate a UID for the greeter user (see steps to reproduce). This appears to be a side effect of the workaround described in https://github.com/NixOS/nixpkgs/pull/440720#issuecomment-3478708765.

The error message found in the log is `Gdm: GdmDisplay: Failed to allocate UID for greeter: User 'gdm-greeter-5' not preallocated and system lacks userdb`.

### Steps to reproduce

This happens for us on a machine configured to use Gnome Remote Desktop with remote login. Depending on the number of users/logins, GDM quickly runs out of the five preallocated users, resulting in this error. Note that this sometimes occurs with fewer than five users. I think GDM recycles users, but sometimes it takes time, so if a user connects and disconnects multiple times, this error occurs too.

### Expected behaviour

No error allocating a UID for the greeter.

### Screenshots

_No response_

### Relevant log output

```console
Gdm: GdmDisplay: Failed to allocate UID for greeter: User 'gdm-greeter-5' not preallocated and system lacks userdb
```

### Additional context

We worked around this issue by preallocating a bunch of additional users. This configuration is probably not very common, so I don't think this issue is high priority.

Relevant commit: https://github.com/NixOS/nixpkgs/commit/23a2bfcf8a4bc47d53273163cba84afa4f5f08f3

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.59, NixOS, 25.11 (Xantusia), 25.11.20251124.a320ce8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/6wccvb0wrxy3s56mzwn50q8429ckd6zq-source`

### Notify maintainers

@bobby285271
@dasj19
@hedning
@jtojnar

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/465762
