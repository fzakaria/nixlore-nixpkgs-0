From: "Mellowchan" <Mellowchan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prosody: TLS got broken after updating to 25.11
Date: Tue, 23 Sep 2025 15:26:28 +0000
Message-ID: <445565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445565
X-GitHub-Login: Mellowchan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Since switching to 25.11, TLS stopped working for prosody service . I assume it's caused by OpenSSL update, since luasec (1.3.2 - latest release) is not compatible with it.

### Steps to reproduce

Run prosody service with TLS on on Nixos 25.11.

To fix the TLS problem, downgrade to 25.05.

### Expected behaviour

TLS works out of the box if cert is valid.

### Screenshots

_No response_

### Relevant log output
```console
I get `TLS handshare error` from Conversations client and this log from prosody service.


Sep 22 23:45:32 prosody prosody[314]: connPT34Q6HUMJl1: New connection FD 28 (192.168.5.3, 41670, 5.255.116.109, 5222) on server FD 13 (*, 5222)
Sep 22 23:45:32 prosody prosody[314]: connPT34Q6HUMJl1: Connected (FD 28 (192.168.5.3, 41670, 5.255.116.109, 5222))
Sep 22 23:45:32 prosody prosody[314]: c2s38f5a300: Client connected
Sep 22 23:45:32 prosody prosody[314]: runner-nTolpz-AxwC: creating new coroutine
Sep 22 23:45:32 prosody prosody[314]: c2s38f5a300: Client sent opening <stream:stream> to xmpp.mellowchan.xyz
Sep 22 23:45:32 prosody prosody[314]: c2s38f5a300: Sending[c2s_unauthed]: <?xml version='1.0'?>
Sep 22 23:45:32 prosody prosody[314]: c2s38f5a300: Sent reply <stream:stream> to client
Sep 22 23:45:32 prosody prosody[314]: c2s38f5a300: Not offering authentication on insecure connection
Sep 22 23:45:32 prosody prosody[314]: c2s38f5a300: Sending[c2s_unauthed]: <stream:features>
Sep 22 23:45:32 prosody prosody[314]: connPT34Q6HUMJl1: Sent 418 out of 418 buffered bytes
Sep 22 23:45:32 prosody prosody[314]: c2s38f5a300: Received[c2s_unauthed]: <starttls xmlns='urn:ietf:params:xml:ns:xmpp-tls' xml:lang='en'>
Sep 22 23:45:32 prosody prosody[314]: c2s38f5a300: Sending[c2s_unauthed]: <proceed xmlns='urn:ietf:params:xml:ns:xmpp-tls'>
Sep 22 23:45:32 prosody prosody[314]: connPT34Q6HUMJl1: Start TLS after write
Sep 22 23:45:32 prosody prosody[314]: c2s38f5a300: TLS negotiation started for c2s_unauthed...
Sep 22 23:45:32 prosody prosody[314]: connPT34Q6HUMJl1: Sent 50 out of 50 buffered bytes
Sep 22 23:45:32 prosody prosody[314]: connPT34Q6HUMJl1: Prepared to start TLS
Sep 22 23:45:32 prosody prosody[314]: connPT34Q6HUMJl1: Starting TLS now
Sep 22 23:45:32 prosody prosody[314]: connPT34Q6HUMJl1: TLS handshake error: no shared cipher
Sep 22 23:45:32 prosody prosody[314]: c2s38f5a300: Client disconnected: no shared cipher
Sep 22 23:45:32 prosody prosody[314]: c2s38f5a300: Destroying unbound session for <(unknown)@xmpp.mellowchan.xyz>: no shared cipher
```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.11 (Xantusia), 25.11.20250921.554be64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/yw0wijix50n0y2ii15sk8kvnwgalpq6f-source`
```
### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/445565
