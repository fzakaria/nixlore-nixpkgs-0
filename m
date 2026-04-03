From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/roundcube: cannot upload attachment smaller than maxAttachmentSize
Date: Fri, 03 Apr 2026 07:59:19 +0000
Message-ID: <506235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506235
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When using the default 18M maxAttachmentSize, I still get an nginx "413 Request Entity Too Large" when uploading a 14M attachment. I *suspect* this might be due to nginx `client_max_body_size` not being set yet, but would have to validate.

### Steps to reproduce

upload a 14M attachment

### Expected behaviour

successful upload since 14<18

### Screenshots

_No response_

### Relevant log output
```console
Apr 02 21:37:07 nixos nginx[2400127]: 2026/04/02 21:37:07 [error] 2400127#2400127: *521925 client intended to send too large body: 14246448 bytes, client: 77.174.43.115, server: webmail.redacted.nl, request: "POST /?_task=mail&_remote=1&_from=compose&_id=96335203169cee077a3bc0&_uploadid=upload1775165827674&_action=upload HTTP/2.0", host: "webmail.redacted.nl", referrer: "https://webmail.redacted.nl/?_task=mail&_action=compose&_id=96335203169cee077a3bc0"
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.47, NixOS, 26.05 (Yarara), 26.05.20260319.a1ab032`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `not found`

### Notify maintainers

@Vskilet @Ma27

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
GitHub: https://github.com/NixOS/nixpkgs/issues/506235
