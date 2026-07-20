From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syncplay: fails to connect to TLS-enabled servers
Date: Mon, 20 Jul 2026 15:05:48 +0000
Message-ID: <543881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543881
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Attempting to connect to a TLS-enabled Syncplay server, such as the official `syncplay.pl:8995`, fails and repeatedly logs the following error:

```
Unhandled Error
Traceback (most recent call last):
  File "/nix/store/53xai2r1z3d8qcs46ragsb2kamn7wymn-syncplay-1.7.5/lib/syncplay/syncplay/vendor/qt5reactor.py", line 153, in _read
    why = w.doRead()
  File "/nix/store/rqkjzz6s6prjrnxv8x22c9cls8sg91mm-python3.14-twisted-26.4.0/lib/python3.14/site-packages/twisted/internet/tcp.py", line 253, in doRead
    return self._dataReceived(data)
  File "/nix/store/rqkjzz6s6prjrnxv8x22c9cls8sg91mm-python3.14-twisted-26.4.0/lib/python3.14/site-packages/twisted/internet/tcp.py", line 258, in _dataReceived
    rval = self.protocol.dataReceived(data)
  File "/nix/store/rqkjzz6s6prjrnxv8x22c9cls8sg91mm-python3.14-twisted-26.4.0/lib/python3.14/site-packages/twisted/protocols/tls.py", line 335, in dataReceived
    self._checkHandshakeStatus()
  File "/nix/store/rqkjzz6s6prjrnxv8x22c9cls8sg91mm-python3.14-twisted-26.4.0/lib/python3.14/site-packages/twisted/protocols/tls.py", line 266, in _checkHandshakeStatus
    self.wrappedProtocol.handshakeCompleted()
  File "/nix/store/rqkjzz6s6prjrnxv8x22c9cls8sg91mm-python3.14-twisted-26.4.0/lib/python3.14/site-packages/twisted/internet/endpoints.py", line 228, in handshakeCompleted
    self._wrappedProtocol.handshakeCompleted()
  File "/nix/store/53xai2r1z3d8qcs46ragsb2kamn7wymn-syncplay-1.7.5/lib/syncplay/syncplay/protocols.py", line 405, in handshakeCompleted
    if (self._serverCertificateTLS.get_extension(x).get_short_name() == b'subjectAltName'):
builtins.AttributeError: 'X509' object has no attribute 'get_extension'
```

### Steps to reproduce

1. Run Syncplay (tested on 753cc8a3a87467296ddd1fa93f0cc3e81120ee46)
2. Connect to the official server `syncplay.pl:8995`
3. Observe the repeated failure and error logs.

### Expected behaviour

1. Run Syncplay
2. Connect to the official server `syncplay.pl:8995`
3. Observe a working connection without error logs.

### Screenshots

_No response_

### Relevant log output

```console
Unhandled Error
Traceback (most recent call last):
  File "/nix/store/53xai2r1z3d8qcs46ragsb2kamn7wymn-syncplay-1.7.5/lib/syncplay/syncplay/vendor/qt5reactor.py", line 153, in _read
    why = w.doRead()
  File "/nix/store/rqkjzz6s6prjrnxv8x22c9cls8sg91mm-python3.14-twisted-26.4.0/lib/python3.14/site-packages/twisted/internet/tcp.py", line 253, in doRead
    return self._dataReceived(data)
  File "/nix/store/rqkjzz6s6prjrnxv8x22c9cls8sg91mm-python3.14-twisted-26.4.0/lib/python3.14/site-packages/twisted/internet/tcp.py", line 258, in _dataReceived
    rval = self.protocol.dataReceived(data)
  File "/nix/store/rqkjzz6s6prjrnxv8x22c9cls8sg91mm-python3.14-twisted-26.4.0/lib/python3.14/site-packages/twisted/protocols/tls.py", line 335, in dataReceived
    self._checkHandshakeStatus()
  File "/nix/store/rqkjzz6s6prjrnxv8x22c9cls8sg91mm-python3.14-twisted-26.4.0/lib/python3.14/site-packages/twisted/protocols/tls.py", line 266, in _checkHandshakeStatus
    self.wrappedProtocol.handshakeCompleted()
  File "/nix/store/rqkjzz6s6prjrnxv8x22c9cls8sg91mm-python3.14-twisted-26.4.0/lib/python3.14/site-packages/twisted/internet/endpoints.py", line 228, in handshakeCompleted
    self._wrappedProtocol.handshakeCompleted()
  File "/nix/store/53xai2r1z3d8qcs46ragsb2kamn7wymn-syncplay-1.7.5/lib/syncplay/syncplay/protocols.py", line 405, in handshakeCompleted
    if (self._serverCertificateTLS.get_extension(x).get_short_name() == b'subjectAltName'):
builtins.AttributeError: 'X509' object has no attribute 'get_extension'
```

### Additional context

Upstream issue: https://github.com/Syncplay/syncplay/issues/774. This appears to be due to pyOpenSSL 26.2.0 (so presumably caused by bf2d049739a5).

Syncplay has [fixed the issue on `HEAD`](https://github.com/Syncplay/syncplay/pull/775), but has not made a release yet.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.11 (Zokor), 26.11.20260715.753cc8a`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Lix, like Nix) 2.96.0-dev-pre20260717-dev_4c4d8b8
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: signed-caches, gc
System configuration file: /etc/nix/nix.conf
User configuration files: /home/qyriad/.config/nix/nix.conf:/nix/store/ihq3kim72pbm3ii3v8w8w2a33yf5v7bl-plasma-workspace-6.7.2/etc/xdg/nix/nix.conf:/nix/store/6cb3zjnwz0v3dz0cxralv4ym8y9al7hd-kglobalacceld-6.7.2/etc/xdg/nix/nix.conf:/nix/store/vah0fry2dsj8n2ai17ig7lb90xkw4sk5-baloo-6.27.0/etc/xdg/nix/nix.conf:/home/qyriad/.config/kdedefaults/nix/nix.conf:/home/qyriad/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/qyriad/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/qyriad/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/qyriad/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/i8bb62b2p0xnmrd6pnrrh2mjfkd37vc2-lix-patched-2.96.0-dev-pre20260717-dev_4c4d8b8/share`
 - nixpkgs: `/nix/store/7hlsbdxjq2mgczhlipabzn52sarzx0yd-source`



### Notify maintainers

cc @Assistant 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/543881
