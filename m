From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/programs/ssh: unable to use libykcs11.so or opensc-pkcs11.so since NixOS 26.05
Date: Sun, 31 May 2026 21:33:03 +0000
Message-ID: <526515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526515
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Upgrading to NixOS 26.05 broke SSH authentication using a key stored in a PIV smartcard (a Yubikey in my case).

`ssh-keygen` works and returns the public key associated with my Yubikey PIV applet using OpenSC or Yubico library:
```
$ ssh-keygen -D /nix/store/ak8bafnmvadbfc4k2i2v08bfx6p1p0r5-opensc-0.27.1/lib/opensc-pkcs11.so
ecdsa-sha2-nistp256 AAAA<redacted> PIV AUTH pubkey
$ ssh-keygen -D /nix/store/dajaf335xdgp4x38wl7i38f09b7kbrpq-yubico-piv-tool-2.7.3/lib/libykcs11.so
ecdsa-sha2-nistp256 AAAA<redacted> Public key for PIV Authentication
ecdsa-sha2-nistp256 AAAA<redacted> Public key for Retired Key 1
ssh-rsa AAAA<redacted> Public key for PIV Attestation
```
### Steps to reproduce

This requires a PIV smartcard containing a SSH key to reproduce.

Connecting to a OpenSSH server configured to accept the public key:
```
$ ssh -v -I /nix/store/ak8bafnmvadbfc4k2i2v08bfx6p1p0r5-opensc-0.27.1/lib/opensc-pkcs11.so server
```
### Expected behaviour

A PIN prompt should appear and then wait for a physical button press.

### Screenshots

_No response_

### Relevant log output
```console
$ ssh -v -I /nix/store/ak8bafnmvadbfc4k2i2v08bfx6p1p0r5-opensc-0.27.1/lib/opensc-pkcs11.so server
debug1: OpenSSH_10.3p1, OpenSSL 3.6.2 7 Apr 2026
[...]
debug1: provider /nix/store/ak8bafnmvadbfc4k2i2v08bfx6p1p0r5-opensc-0.27.1/lib/opensc-pkcs11.so: manufacturerID <OpenSC Project> cryptokiVersion 2.20 libraryDescription <OpenSC smartcard framework> libraryVersion 0.27
debug1: provider /nix/store/ak8bafnmvadbfc4k2i2v08bfx6p1p0r5-opensc-0.27.1/lib/opensc-pkcs11.so slot 0: label <SSH> manufacturerID <piv_II> model <PKCS#15 emulated> serial <redacted> flags 0x40d
debug1: pkcs11_record_key: ECDSA key: provider /nix/store/ak8bafnmvadbfc4k2i2v08bfx6p1p0r5-opensc-0.27.1/lib/opensc-pkcs11.so slot 0 keyid 01
debug1: have 1 keys
debug1: pkcs11_record_key: ECDSA key: provider /nix/store/ak8bafnmvadbfc4k2i2v08bfx6p1p0r5-opensc-0.27.1/lib/opensc-pkcs11.so slot 0 keyid 01
debug1: pkcs11_record_key: Already seen this key at provider /nix/store/ak8bafnmvadbfc4k2i2v08bfx6p1p0r5-opensc-0.27.1/lib/opensc-pkcs11.so slot 0 keyid 01
debug1: pkcs11_fetch_certs: failed to fetch key
debug1: no pubkey loaded from /home/redacted/.ssh/id_rsa
[...]
debug1: Will attempt key: PIV AUTH pubkey ECDSA SHA256:redacted token
debug1: Will attempt key: /home/user/.ssh/id_rsa 
debug1: Will attempt key: /home/user/.ssh/id_ecdsa 
debug1: Will attempt key: /home/user/.ssh/id_ecdsa_sk 
debug1: Will attempt key: /home/user/.ssh/id_ed25519
debug1: Will attempt key: /home/user/.ssh/id_ed25519_sk 
debug1: Offering public key: PIV AUTH pubkey ECDSA SHA256:redacted token
debug1: Authentications that can continue: publickey
debug1: Trying private key: /home/user/.ssh/id_rsa
debug1: Trying private key: /home/user/.ssh/id_ecdsa
debug1: Trying private key: /home/user/.ssh/id_ecdsa_sk
debug1: Trying private key: /home/user/.ssh/id_ed25519
debug1: Trying private key: /home/user/.ssh/id_ed25519_sk
debug1: No more authentication methods to try.
user@192.168.1.2: Permission denied (publickey).
```
### Additional context

I don't see any difference between OpenSSH module between 25.11 and 26.05. However the fact that the regression can be reproduced with both `opensc-pkcs11.so` and `libykcs11.so` seems to indicate that somehow OpenSSH client behavior changed.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05.20260528.ec942ba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/hmqgwax4s290mg1mi1g9vbabyjckr0db-lix-2.94.2/share`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/lff22h6g4kvy848a7z8prfb0cgmy2hgy-source`

### Notify maintainers

@michaeladler (opensc library)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/526515
