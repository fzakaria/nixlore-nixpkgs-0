From: "fleaz" <fleaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glitchtip: fails to start on 25.05
Date: Mon, 25 Aug 2025 18:06:12 +0000
Message-ID: <436831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436831
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Hey,
the package for Glitchtip in 25.05 is currently broken and wont start because it's complaining about the missing dependency `PyYAML`.
Allegedly the option HEADLESS_SERVE_SPECIFICATION needs PyYAML, but even when setting it explicitly to False in the settings block of the module, the same exception occurs. The latest version in unstable, works as expected.

### Steps to reproduce

Activate the services.glitchtip module on a machine which uses the 25.05 channel

### Expected behaviour

glitchtip.service should start

### Screenshots

_No response_

### Relevant log output

```console
Aug 25 17:51:59 marge systemd[1]: Starting GlitchTip...
Aug 25 17:52:05 marge glitchtip-pre-start[2639330]: SystemCheckError: System check identified some issues:
Aug 25 17:52:05 marge glitchtip-pre-start[2639330]: CRITICALS:
Aug 25 17:52:05 marge glitchtip-pre-start[2639330]: ?: HEADLESS_SERVE_SPECIFICATION requires PyYAML to be installed
Aug 25 17:52:05 marge glitchtip-pre-start[2639330]: WARNINGS:
Aug 25 17:52:05 marge glitchtip-pre-start[2639330]: ?: settings.ACCOUNT_EMAIL_REQUIRED is deprecated, use: settings.ACCOUNT_SIGNUP_FIELDS = ['email*', 'password1*', 'password2*']
Aug 25 17:52:05 marge glitchtip-pre-start[2639330]: ?: settings.ACCOUNT_USERNAME_REQUIRED is deprecated, use: settings.ACCOUNT_SIGNUP_FIELDS = ['email*', 'password1*', 'password2*']
Aug 25 17:52:06 marge systemd[1]: glitchtip.service: Control process exited, code=exited, status=1/FAILURE
Aug 25 17:52:06 marge systemd[1]: glitchtip.service: Failed with result 'exit-code'.
Aug 25 17:52:06 marge systemd[1]: Failed to start GlitchTip.
Aug 25 17:52:06 marge systemd[1]: glitchtip.service: Consumed 6.777s CPU time, 117.1M memory peak.
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.31, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/store/wbnc7iyakzxn8rgl7d6k132q39kqjzg7-b4jj63m781ai8mnja7dgz0kpr3pymf8y-source`
```

(hint: this is a server managed with colmena, so the local channel is not used and therefore outdated)

### Notify maintainers

@Defelo @felbinger 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/436831
