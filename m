From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux: target, buildDTBs are not overridable for generic kernels
Date: Sun, 21 Jun 2026 14:29:35 +0000
Message-ID: <533937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533937
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

It's really annoying to try to override the new `target`/`buildDTBs` arguments from #530133 for generic kernels. `linux.override { target = "vmlinuz.efi"; }` should just work.

As [discussed on Matrix](https://matrix.to/#/!CTCrFzsBPYmDLmrja4:0upti.me/$gHeCYy7iuLSaVPaxy9XrybnL30MmwtBOdMWqc0GmoAk?via=nixos.org&via=matrix.org&via=tchncs.de) this is not the expected situation. I'm too tired to figure it out so leaving it as an issue for now.

### Steps to reproduce

```
nix-repl> linux
«derivation /nix/store/l0kh9fhr7d3mdmr0r5lym8a4wnhgvzzx-linux-6.18.36.drv»

nix-repl> linux.target
"Image"

nix-repl> (linux.override { target = "vmlinuz.efi"; })        
«derivation /nix/store/l0kh9fhr7d3mdmr0r5lym8a4wnhgvzzx-linux-6.18.36.drv»

nix-repl> (linux.override { target = "vmlinuz.efi"; }).target
"Image"
```

(Note the lack of changes)

### Expected behaviour

`target` and such are overridable for the `pkgs/os-specific/linux/kernel/generic.nix`-based linux kernels

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Reported by @MatthewCroughan 

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 7.0.12, NixOS, 26.11 (Zokor), 26.11.20260610.9ae611a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7+4`
 - nixpkgs: `/home/dram/code/config`

also reproducible on `86f122e7aa65b51cdf569ab7e3f30bcfbb7049ef`

### Notify maintainers

@emilazy from #530133

@NixOS/linux-kernel 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/533937
