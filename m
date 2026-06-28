From: "mehdi-sy-h" <mehdi-sy-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bluez: A2DP sink profile occasionally not registered for audio output
Date: Sun, 28 Jun 2026 00:13:14 +0000
Message-ID: <536153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536153
X-GitHub-Login: mehdi-sy-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Regression introduced in bluez 5.86 where some bluetooth speakers (presumably those that support both A2DP source and sink) occasionally do not register an A2DP sink profile upon connection, only A2DP source. Switching to a headset profile (much lower sound quality), or attempting to reconnect the speaker, tends to resolve the issue.

See https://github.com/bluez/bluez/issues/1898 for more information.
The following patch appears to resolve this issue: https://github.com/bluez/bluez/commit/066a164a524e4983b850f5659b921cb42f84a0e0

### Steps to reproduce

Attempt to connect to a speaker that supports both A2DP source and sink profiles. I experience this on my Anker Soundcore 2, though various other devices are reported to be affected.

### Expected behaviour

Device should expose and be using the A2DP sink profile, yet only the A2DP source profile and headset profiles are available.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.36, NixOS, 26.05 (Yarara), 26.05.20260623.667d5cf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/7isc1kmi35qlsqxb201hagr4zy9mkifw-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/536153
