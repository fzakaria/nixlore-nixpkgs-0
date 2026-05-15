From: "jgresty" <jgresty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/regreet: missing dependency on accounts-daemon
Date: Fri, 15 May 2026 22:18:05 +0000
Message-ID: <520642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520642
X-GitHub-Login: jgresty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

regreet version 0.3.0 now depends on accounts-daemon dbus service and will panic if it is not running. As such enabling regreet without also enabling accounts-daemon results in a broken system.

### Steps to reproduce

Set `services.greetd.enable = true` with any backing compositor. It will panic at launch. Also setting `services.accounts-daemon.enable = true` prevents this

### Expected behaviour

Enabling services.greetd also enables accounts-daemon.

### Screenshots

_No response_

### Relevant log output

```console
ERROR regreet: panicked at src/gui/model.rs:132:18:
Couldn't read available users and sessions: MethodError(OwnedErrorName("org.freedesktop.DBus.Error.ServiceUnknown"), Some("The name is not activatable"), Msg { type: Error, serial: 4294967295, sender: UniqueName("org.freedesktop.DBus"), reply-serial: 2, body: Signature("s"), fds: [] })
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.5, NixOS, 26.05 (Yarara), 26.05.20260510.da5ad66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/vp1i814m5cqfzh22bl76s1k9bc8iikkv-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/520642
