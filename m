From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openssh: pkcs11 key enumeration fails with "pin required"
Date: Fri, 28 Nov 2025 20:38:25 +0000
Message-ID: <466049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466049
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (25.11)

### Describe the bug

Observing exactly this bug after upgrading to NixOS 25.11: https://gitlab.archlinux.org/archlinux/packaging/packages/openssh/-/issues/23
OpenSSH fails to enumerate pkcs11 keys, with "pin required" message (visible using `ssh -v`).

### Steps to reproduce

- Use a SSH key stored inside a PKCS11 device (such as Yubikey PIV).
- Try to SSH to remote server with `-v` option.

### Expected behaviour

SSH should be able to use the PKCS11 key. This was working in NixOS 25.05.

### Screenshots

_No response_

### Relevant log output
```console
debug3: process_add: add /nix/store/8ab57wrrv7ph4045c8cmg170w0p0l5hz-opensc-0.26.1/lib/opensc-pkcs11.so
debug1: provider /nix/store/8ab57wrrv7ph4045c8cmg170w0p0l5hz-opensc-0.26.1/lib/opensc-pkcs11.so: manufacturerID <OpenSC Project> cryptokiVersion 2.20 libraryDescription <OpenSC smartcard framework> libraryVersion 0.26
debug1: provider /nix/store/8ab57wrrv7ph4045c8cmg170w0p0l5hz-opensc-0.26.1/lib/opensc-pkcs11.so slot 0: label <SSH> manufacturerID <piv_II> model <PKCS#15 emulated> serial <redacted> flags 0x40d
pin required
debug1: pkcs11_provider_finalize: provider "/nix/store/8ab57wrrv7ph4045c8cmg170w0p0l5hz-opensc-0.26.1/lib/opensc-pkcs11.so" refcount 1 valid 1
debug1: pkcs11_provider_unref: provider "/nix/store/8ab57wrrv7ph4045c8cmg170w0p0l5hz-opensc-0.26.1/lib/opensc-pkcs11.so" refcount 1
debug1: pkcs11_add_provider: provider /nix/store/8ab57wrrv7ph4045c8cmg170w0p0l5hz-opensc-0.26.1/lib/opensc-pkcs11.so returned no keys
debug1: pkcs11_add_provider: no keys; terminate helper
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.59, NixOS, 25.11 (Xantusia), 25.11.20251126.2fecba9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/lnikp51ffqsg336rhdph941jiyrf9bfz-source`

### Notify maintainers

@philiptaron @dasJ @Conni2461 @helsinki-Jo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/466049
