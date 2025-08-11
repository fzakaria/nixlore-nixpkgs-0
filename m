From: "evenbrenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: alsa-utils: Cannot find ALSA plugins on non-NixOS system
Date: Mon, 11 Aug 2025 11:48:08 +0000
Message-ID: <432786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432786
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

In https://github.com/NixOS/nixpkgs/pull/267069, the `aplay` program from `alsa-utils` was wrapped with `ALSA_PLUGIN_DIR` so that the PipeWire library would be picked up on non-NixOS systems. From what I gather, this is also necessary for `alsabat`, `alsamixer`, `amixer`, `iecset` and `speaker-test`, but there might be more.

How about wrapping these binaries too, or maybe all the binaries in `alsa-utils`?

@DamienCassou

### Steps to reproduce

Run `alsamixer` on a non-NixOS system with PipeWire.

### Expected behaviour

All alsa-utils binaries should run successfully on non-NixOS systems

### Screenshots

_No response_

### Relevant log output

```console
ALSA lib dlmisc.c:339:(snd_dlobj_cache_get0) Cannot open shared library libasound_module_ctl_pipewire.so (/nix/store/ap1g7dnwz1pyinx0wlj0m0z9ypzl7pyw-alsa-lib-1.2.13/lib/alsa-lib/libasound_module_ctl_pipewire.so: cannot open shared object file: No such file or directory)
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.14.0-27-generic, Ubuntu, 24.04.2 LTS (Noble Numbat), nobuild`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.30.2`
- channels(root): `"nixpkgs"`
- nixpkgs: `/nix/store/vj980b72z6zb0yg6v0a7nzc9rcww3jmn-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/432786
