From: "RdrSeraphim" <RdrSeraphim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: godot: TLS handshake fails, not allowing AssetLib use
Date: Wed, 22 Oct 2025 17:04:38 +0000
Message-ID: <454608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454608
X-GitHub-Login: RdrSeraphim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

It appears that the `mbedtls` that godot provides isn't aligning properly. This does not allow for using the Asset Library functionality and, of lesser importance (for more obvious reasons), the update checker.

### Steps to reproduce

Install `godot`, run `godot`, attempt to use Asset Library or observe the update checker at the bottom right of the startup window.

### Expected behaviour

Should permit use of the asset library.

### Screenshots

https://github.com/user-attachments/assets/2d5d036d-c4e3-4c33-ae7e-63a9c9275420

### Relevant log output
```console
ERROR: Cannot open X509CertificateMbedTLS file 'False'.
   at: load (modules/mbedtls/crypto_mbedtls.cpp:160)
...
/build/source/library/ssl_tls13_generic.c:1552: 0x564e29f765b0: Perform PSA-based ECDH/FFDH computation.
/build/source/library/ssl_tls13_client.c:1950: 0x564e29f765b0: Switch to handshake keys for inbound traffic
/build/source/library/ssl_tls.c:9946: 0x564e29f765b0: x509_verify_cert() returned -9984 (-0x2700)
ERROR: TLS handshake error: -9984
   at: _do_handshake (modules/mbedtls/stream_peer_mbedtls.cpp:88)
mbedtls error: returned -0x2700
```
### Additional context

Similar issues have happened on other distros like Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/godot/-/issues/5

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.3, NixOS, 25.11 (Xantusia), 25.11.20251020.cb82756`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/422l3k4bzdy5k6jx0j84f9yvrp6a8k16-nixpkgs/nixpkgs`

### Notify maintainers

@shiryel @corngood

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
GitHub: https://github.com/NixOS/nixpkgs/issues/454608
