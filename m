From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OVMFFull: support QEMU_PV_VARS
Date: Tue, 10 Feb 2026 20:25:13 +0000
Message-ID: <489197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489197
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Context:
* https://www.qemu.org/docs/master/devel/uefi-vars.html
* https://gitlab.com/qemu-project/edk2/-/blob/master/OvmfPkg/QEMU_PV_VARS.md
* https://gitlab.com/kraxel/virt-firmware-rs/-/blob/main/varstore/README.md?ref_type=heads

qemu + OVMF support a new way of handling secureboot and secure uefi var storage

It seems there are some benefits:
* not requiring SMM
* not requiring EL3 on aarch64
* doesn't require baking SB assets into `OVMF_VARS.fd`

For my own use cases, this seems to greatly simplify things, and allows me to use Rust tooling to produce a SB-enabled var storage json, without needing the actual firmware files.

I think we should:
1. see about enabling `QEMU_PV_VARS` for our OVMF builld (OVMFFull only maybe)
2. see about removing SMM support longer-term, or making it more optional



### Steps to reproduce

n/a

### Expected behaviour

n/a

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

n/a

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/489197
